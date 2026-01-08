import 'dart:async';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:peertube/features/video/manage/video_manage_datasource.dart';
import 'package:peertube/features/video/manage/video_manage_service.dart';
import 'package:peertube/features/video/manage/video_upload_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_manage_providers.g.dart';

@Riverpod(keepAlive: true)
VideoManageDatasource videoManageDatasource(Ref ref) => VideoManageDatasource(
  network: ref.watch(networkServiceProvider),
  httpService: ref.watch(httpServiceProvider),
);

@Riverpod(keepAlive: true)
VideoManageService videoManageService(Ref ref) {
  final service = VideoManageService(
    videoManageDatasource: ref.watch(videoManageDatasourceProvider),
    db: ref.watch(databaseProvider),
  );
  ref.onDispose(() {
    service.dispose();
  });
  return service;
}

@Riverpod(keepAlive: true)
class VideoUploadCaptions extends _$VideoUploadCaptions {
  @override
  Map<String, String?>? build({required String uploadId}) {
    return null;
  }

  @override
  set state(Map<String, String?>? newState) => super.state = newState;

  Future<void> addCaption(String locale, File file) async {
    final uploadId = this.uploadId;

    final dir = await getApplicationDocumentsDirectory();

    final captionsDirPath = '${dir.path}/uploads/$uploadId/captions';
    final captionsDir = Directory(captionsDirPath);

    if (!await captionsDir.exists()) {
      await captionsDir.create(recursive: true);
    }

    final originalName = file.path.split('/').last;

    final newFileName = '${locale}_$originalName';
    final filePath = '$captionsDirPath/$newFileName';

    final savedFile = await file.copy(filePath);

    final updated = state == null
        ? <String, String?>{}
        : Map<String, String?>.from(state!);

    updated[locale] = savedFile.path;
    state = updated;
  }

  void removeCaption(String locale) {
    if (state == null) return;

    final updated = Map<String, String?>.from(state!);

    final path = updated[locale];
    if (path != null) {
      final file = File(path);
      if (file.existsSync()) {
        file.deleteSync();
      }
    }

    updated[locale] = null;
    state = updated.isEmpty ? null : updated;
  }

  File? getCaption(String locale) =>
      state?[locale] == null ? null : File(state![locale]!);
}

class UploadProgressManager {
  static final UploadProgressManager _instance =
      UploadProgressManager._internal();
  factory UploadProgressManager() => _instance;
  UploadProgressManager._internal();

  final ProgressManager<String> _manager = ProgressManager<String>();

  Stream<double> getProgressStream(String uploadId) =>
      _manager.getProgressStream(uploadId);
  void setProgress(String uploadId, double progress) =>
      _manager.setProgress(uploadId, progress);
  void dispose(String uploadId) => _manager.dispose(uploadId);
}

@riverpod
Stream<double> streamUploadProgress(
  Ref ref, {
  required String uploadId,
}) async* {
  ref.onDispose(() {
    UploadProgressManager().dispose(uploadId);
  });
  yield* UploadProgressManager().getProgressStream(uploadId);
}

@Riverpod(keepAlive: true)
class CurrentVideoFileToUpload extends _$CurrentVideoFileToUpload {
  @override
  File? build() {
    return null;
  }

  @override
  set state(File? newState) => super.state = newState;

  File? update(File? Function(File? state) cb) => state = cb(state);
}

@riverpod
Stream<List<VideoUpload>> uploads(Ref ref, {required int accountId}) =>
    ref.watch(videoManageServiceProvider).watchUploads(accountId);
