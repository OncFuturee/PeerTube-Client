import 'dart:async';
import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_download_providers.g.dart';

@Riverpod(keepAlive: true)
VideoDownloadDatasource videoDownloadDataSource(Ref ref) {
  return VideoDownloadDatasource(
    dio: ref.watch(peertubeClientProvider),
    network: ref.watch(networkServiceProvider),
  );
}

@Riverpod(keepAlive: true)
VideoDownloadService videoDownloadService(Ref ref) {
  final db = ref.watch(databaseProvider);
  return VideoDownloadService(db: db);
}

@riverpod
class DownloadEntryById extends _$DownloadEntryById {
  @override
  Future<DownloadEntry?> build(int id) async {
    final service = ref.watch(videoDownloadServiceProvider);
    return await service.getDownload(id);
  }

  Future<void> updateDownload(DownloadEntry entry) async {
    final service = ref.watch(videoDownloadServiceProvider);
    await service.updateDownload(entry);
    state = AsyncValue.data(entry);
  }
}

@Riverpod(keepAlive: true)
class DownloadEntries extends _$DownloadEntries {
  @override
  Map<int, DownloadEntry> build() {
    _loadEntries();
    return {};
  }

  Map<int, CancelToken> cancelTokens = {};

  Future<void> _loadEntries() async {
    final service = ref.watch(videoDownloadServiceProvider);
    final entries = await service.getAllDownloads();
    state = ({for (var entry in entries) entry.id!: entry});
  }

  Future<void> refresh() async {
    await _loadEntries();
  }

  Future<void> _updateEntry(DownloadEntry entry) async {
    final service = ref.watch(videoDownloadServiceProvider);
    await service.updateDownload(entry);
    final currentEntries = Map<int, DownloadEntry>.from(state);
    currentEntries[entry.id!] = entry;
    state = currentEntries;
  }

  Future<void> addDownload(DownloadEntry entry) async {
    final service = ref.watch(videoDownloadServiceProvider);
    final id = await service.addDownload(entry);
    entry.id = id;
    final currentEntries = Map<int, DownloadEntry>.from(state);
    currentEntries[id] = entry;
    state = currentEntries;
  }

  Future<void> deleteDownload(int id) async {
    final service = ref.watch(videoDownloadServiceProvider);
    await service.deleteDownload(id);
    final currentEntries = Map<int, DownloadEntry>.from(state);
    cancelTokens.remove(id);
    currentEntries.remove(id);
    state = currentEntries;
  }

  Future<void> cancelDownload({required int id}) async {
    if (cancelTokens.containsKey(id)) {
      cancelTokens[id]!.cancel('Download cancelled by user');
    }
    await deleteDownload(id);
  }

  Future<void> downloadAndTrack({
    required VideoAbstract video,
    required int accountId,
    required VideoFile videoFile,
    required int videoFileSize,
    required String savePath,
    required bool useVideoHost,
    required VoidCallback onDownloadEnded,
  }) async {
    final service = ref.read(videoDownloadServiceProvider);

    final existingEntry = state.values.firstWhereOrNull(
      (entry) =>
          entry.videoDownloadedUuid == video.uuid &&
          entry.accountId == accountId,
    );

    DownloadEntry entry =
        existingEntry ??
        DownloadEntry.fromVideo(
          accountId: accountId,
          status: DownloadStatus.notStarted,
          audioOnly:
              videoFile.hasAudio == true &&
              (videoFile.hasVideo ?? true) == false,
          downloadedAt: DateTime.now(),
          videoDownloadedUuid: video.uuid,
          filePath: '',
          video: video,
        );
    try {
      final insertedId = existingEntry?.id! ?? await service.addDownload(entry);
      entry = entry.copyWith(id: insertedId, status: DownloadStatus.inProgress);
      await _updateEntry(entry);

      if (video.previewPath != null &&
          video.previewPath!.isNotEmpty &&
          existingEntry?.previewPath == null) {
        final previewPath = await ref
            .read(videoDownloadDataSourceProvider)
            .downloadPreviewImage(
              previewPath: video.previewPath!,
              videoHost: useVideoHost ? video.account.host : null,
            );
        entry = entry.copyWith(previewPath: previewPath);
        await _updateEntry(entry);
      }

      final cancelToken = CancelToken();
      cancelTokens[entry.id!] = cancelToken;

      final filePath = await ref
          .watch(videoDownloadDataSourceProvider)
          .downloadVideoFile(
            videoId: video.id,
            videoFileId: videoFile.id,
            fileTitle: video.name,
            saveDirectory: savePath,
            audioOnly: entry.audioOnly,
            videoFileSize: videoFileSize,
            cancelToken: cancelToken,
            onReceiveProgress: (received, _) {
              final progress = videoFileSize > 0
                  ? received / videoFileSize
                  : 0.0;
              // log.info(
              //   'Download progress for download ${entry.id}: ${progress.toStringAsFixed(2)}',
              // );
              if (entry.id != null) {
                DownloadProgressManager().setProgress(entry.id!, progress);
              }
            },
            videoHost: useVideoHost ? video.account.host : null,
          );

      _updateEntry(
        entry.copyWith(status: DownloadStatus.completed, filePath: filePath),
      );
      if (entry.id != null) {
        DownloadProgressManager().setProgress(entry.id!, 1.0);
        DownloadProgressManager().dispose(entry.id!);
        cancelTokens.remove(entry.id!);
        onDownloadEnded();
      }
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) {
        return;
      }
      await _updateEntry(
        entry.copyWith(
          status: DownloadStatus.failed,
          errorMessage: e.toString(),
        ),
      );
      if (entry.id != null) {
        DownloadProgressManager().setProgress(entry.id!, 0.0);
        DownloadProgressManager().dispose(entry.id!);
      }
      rethrow;
    }
  }
}

class DownloadProgressManager {
  static final DownloadProgressManager _instance =
      DownloadProgressManager._internal();
  factory DownloadProgressManager() => _instance;
  DownloadProgressManager._internal();

  final ProgressManager<int> _manager = ProgressManager<int>();

  Stream<double> getProgressStream(int downloadId) =>
      _manager.getProgressStream(downloadId);
  void setProgress(int downloadId, double progress) =>
      _manager.setProgress(downloadId, progress);
  void dispose(int downloadId) => _manager.dispose(downloadId);
}

@riverpod
Stream<double> streamDownloadProgress(
  Ref ref, {
  required int downloadId,
}) async* {
  ref.onDispose(() {
    DownloadProgressManager().dispose(downloadId);
  });
  yield* DownloadProgressManager().getProgressStream(downloadId);
}

@Riverpod(keepAlive: true)
class SelectedDownloadEntry extends _$SelectedDownloadEntry {
  @override
  FutureOr<DownloadEntry> build() async {
    return Future.error(NoDataException());
  }

  Future<void> loadSelectedDownloadEntry({
    required int downloadEntryId,
    int? startTime,
    int? endTime,
  }) async {
    if (state is AsyncData<DownloadEntry> &&
        (state as AsyncData<DownloadEntry>).value.id == downloadEntryId) {
      return;
    }

    state = const AsyncValue.loading();

    try {
      ref.read(selectedVideoDetailsProvider.notifier).clear();

      final downloadEntry = await ref
          .read(videoDownloadServiceProvider)
          .getDownload(downloadEntryId);
      if (downloadEntry == null) {
        throw Exception('Cannot find the download entry');
      }
      await _initializeElementsWithDownloadEntry(downloadEntry, endTime);
      state = AsyncValue.data(downloadEntry);
      ref
          .read(isMiniPlayerVisibleProvider.notifier)
          .update((_) => MiniPlayerState.download);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> clear() async {
    final videoPlayerController = ref.read(myVideoPlayerControllerProvider);
    if (videoPlayerController != null) {
      final account = await ref.read(currentConnectedAccountProvider.future);
      if (account.isLocal && state is AsyncData<DownloadEntry>) {
        await ref
            .read(localHistoryProvider.notifier)
            .updateCurrentPosition(
              (state as AsyncData<DownloadEntry>).value.uuid,
              videoPlayerController.value.position.inSeconds,
            );
      }
    }
    ref.read(myVideoPlayerControllerProvider.notifier).clear();

    ref
        .read(isMiniPlayerVisibleProvider.notifier)
        .update((_) => MiniPlayerState.hidden);

    ref.invalidateSelf();
  }

  Future<void> _initializeElementsWithDownloadEntry(
    DownloadEntry entry,
    int? endTime,
  ) async {
    final videoPlayerControllerNotifier = ref.read(
      myVideoPlayerControllerProvider.notifier,
    );
    await videoPlayerControllerNotifier.initializePlayerWithDownloadEntry(
      entry,
      endTime,
    );

    final account = await ref.read(currentConnectedAccountProvider.future);

    final autoPlayEnabled = account.isLocal
        ? ref.read(localAutoPlayVideoProvider)
        : (await ref.read(userServiceProvider).getMyUser()).autoPlayVideo;

    if (autoPlayEnabled) {
      videoPlayerControllerNotifier.play();
    } else {
      ref.read(showControlsProvider.notifier).showPermanently();
    }
  }
}
