import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peertube/features/video/chapters/chapters.dart';
import 'package:peertube/features/video/manage/video_manage_datasource.dart';
import 'package:peertube/features/video/manage/video_manage_providers.dart';
import 'package:peertube/features/video/manage/video_update_params_model.dart';
import 'package:peertube/features/video/manage/video_upload_model.dart';
import 'package:peertube/features/video/manage/video_upload_notifications.dart';
import 'package:peertube/shared/shared.dart';
import 'package:sqflite/sqflite.dart';

class VideoManageService {
  final VideoManageDatasource videoManageDatasource;
  final Database db;

  VideoManageService({required this.videoManageDatasource, required this.db});

  final _uploadsController = StreamController<List<VideoUpload>>.broadcast();

  void dispose() {
    _uploadsController.close();
  }

  Stream<List<VideoUpload>> watchUploads(int accountId) async* {
    yield await _getAllVideoUploadsByAccountId(accountId);
    yield* _uploadsController.stream;
  }

  Future<void> _notifyChange(int accountId) async {
    final uploads = await _getAllVideoUploadsByAccountId(accountId);
    _uploadsController.add(uploads);
  }

  /// -------- UPDATE MANAGEMENT METHODS --------

  Future<void> updateVideoFromVideo({
    required String videoUuid,
    required VideoUpdateParams videoUpdateParams,
    Optional<List<Chapter>>? chapters,
    Map<String, String?>? captions,
  }) async {
    await videoManageDatasource.updateVideo(
      videoUuid: videoUuid,
      videoUpdateParams: videoUpdateParams,
    );

    if (chapters != null) {
      await videoManageDatasource.updateChapters(
        videoUuid: videoUuid,
        chapters: chapters.value ?? [],
      );
    }

    if (captions != null) {
      for (final entry in captions.entries) {
        final languageCode = entry.key;
        final captionPath = entry.value;

        if (captionPath != null) {
          final captionFile = File(captionPath);
          if (await captionFile.exists()) {
            await videoManageDatasource.updateVideoCaption(
              videoUuid: videoUuid,
              languageCode: languageCode,
              captionFile: captionFile,
            );
          } else {
            throw Exception('File not found: $captionPath');
          }
        }
      }
    }
  }

  /// -------- UPLOAD MANAGEMENT METHODS --------

  Future<String?> createUpload({
    required File file,
    required String filename,
    required String name,
    required int channelId,
    required int accountId,
    File? thumbnailFile,
  }) async {
    final response = await videoManageDatasource.initResumableUpload(
      contentLength: await file.length(),
      contentType: 'application/octet-stream',
      filename: filename,
      name: name,
      channelId: channelId,
      thumbnailFile: thumbnailFile,
    );

    if (response != null) {
      final uploadId = Uri.parse(response).queryParameters['upload_id'];
      if (uploadId != null) {
        await _createVideoUploadSQL(
          upload: VideoUpload(
            uploadId: uploadId,
            accountId: accountId,
            filePath: file.path,
            isManageFinished: false,
            createdAt: DateTime.now(),
            status: UploadStatus.notStarted,
            name: name,
            channelId: channelId,
          ),
        );
        await _notifyChange(accountId);
        return uploadId;
      }
    }
    return null;
  }

  Future<void> startUpload({
    required String uploadId,
    required int accountId,
  }) async {
    final notificationService = NotificationService();
    String fileName = 'Unknown file';

    try {
      await requestNotificationPermission();
      final upload = await getVideoUploadByUploadId(uploadId);
      fileName = upload.filePath.split('/').last;
      final file = File(upload.filePath);

      if (!await file.exists()) {
        await _handleUploadFailure(
          uploadId: uploadId,
          accountId: accountId,
          fileName: fileName,
          error: 'File not found',
          notificationService: notificationService,
        );
        return;
      }

      int? resumeOffset;
      if (upload.status != UploadStatus.notStarted) {
        resumeOffset = await videoManageDatasource.resumeUpload(
          uploadId: uploadId,
          fileSize: await file.length(),
        );
      }

      await _updateVideoUploadSQL(
        uploadId: uploadId,
        accountId: accountId,
        status: Optional(UploadStatus.inProgress),
      );

      final uuid = await _uploadFileInChunks(
        file,
        uploadId: uploadId,
        accountId: accountId,
        startOffset: resumeOffset,
        notificationService: notificationService,
      );

      final lastUploadStatus = (await getVideoUploadByUploadId(
        uploadId,
      )).status;

      if (lastUploadStatus == UploadStatus.canceled) {
        await deleteUpload(uploadId: uploadId, accountId: accountId);
        await notificationService.cancel(uploadId);
        return;
      }

      if (lastUploadStatus != UploadStatus.inProgress) {
        await notificationService.cancel(uploadId);
        return;
      }

      await _updateVideoUploadSQL(
        uploadId: uploadId,
        accountId: accountId,
        status: Optional(UploadStatus.completed),
        videoUuid: Optional(uuid),
      );

      await _updateVideoFromUpload(uploadId: uploadId, accountId: accountId);

      await notificationService.showUploadComplete(
        uploadId: uploadId,
        fileName: fileName,
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == HttpStatus.notFound) {
        await notificationService.cancel(uploadId);
        return;
      }

      await _handleUploadFailure(
        uploadId: uploadId,
        accountId: accountId,
        fileName: fileName,
        error: 'Network error',
        notificationService: notificationService,
      );
      rethrow;
    } catch (e) {
      await _handleUploadFailure(
        uploadId: uploadId,
        accountId: accountId,
        fileName: fileName,
        error: e.toString(),
        notificationService: notificationService,
      );
      rethrow;
    }
  }

  Future<void> _handleUploadFailure({
    required String uploadId,
    required int accountId,
    required String fileName,
    required String error,
    required NotificationService notificationService,
  }) async {
    await notificationService.cancel(uploadId);

    await _updateVideoUploadSQL(
      uploadId: uploadId,
      accountId: accountId,
      status: Optional(UploadStatus.failed),
    );

    await notificationService.showUploadFailed(
      uploadId: uploadId,
      fileName: fileName,
      error: error,
    );
  }

  Future<void> updateUpload({
    required String uploadId,
    required int accountId,

    bool? isManageFinished,
    Optional<File?>? thumbnailFile,
    Optional<List<Chapter>>? chapters,
    Map<String, String?>? captions,
    Optional<String?>? filename,
    Optional<int?>? category,
    int? channelId,
    int? commentsPolicy,
    Optional<String?>? description,
    bool? downloadEnabled,
    Optional<String?>? language,
    Optional<int?>? licence,
    String? name,
    bool? nsfw,
    List<int>? nsfwFlags,
    String? nsfwSummary,
    DateTime? originallyPublishedAt,
    int? privacy,
    Map<String, dynamic>? scheduleUpdate,
    Optional<String?>? support,
    List<String>? tags,
    List<String>? videoPasswords,
    bool? waitTranscoding,
  }) async {
    final upload = await getVideoUploadByUploadId(uploadId);

    switch (upload.status) {
      case UploadStatus.inProgress:
      case UploadStatus.notStarted:
      case UploadStatus.paused:
        await _updateVideoUploadSQL(
          uploadId: upload.uploadId,
          accountId: accountId,
          isManageFinished: isManageFinished,
          chapters: chapters,
          captions: Optional(captions),
          thumbnailFilePath: thumbnailFile == null
              ? null
              : Optional(
                  thumbnailFile.value == null
                      ? null
                      : await _saveThumbnail(
                          uploadId: uploadId,
                          thumbnailFile: thumbnailFile.value!,
                        ),
                ),
          filename: filename,
          name: name,
          channelId: channelId,
          description: description,
          privacy: privacy,
          category: category,
          licence: licence,
          language: language,
          waitTranscoding: waitTranscoding,
          support: support,
          nsfw: nsfw,
          nsfwSummary: nsfwSummary,
          nsfwFlags: nsfwFlags,
          tags: tags,
          commentsPolicy: commentsPolicy,
          downloadEnabled: downloadEnabled,
          originallyPublishedAt: originallyPublishedAt,
          scheduleUpdate: scheduleUpdate,
          videoPasswords: videoPasswords,
        );
        break;

      case UploadStatus.completed:
        if (upload.videoUuid == null) {
          throw Exception('Upload video UUID is null');
        }

        var videoUpdateParams = VideoUpdateParams(
          name: name,
          channelId: channelId,
          description: description,
          privacy: privacy,
          category: category,
          licence: licence,
          language: language,
          waitTranscoding: waitTranscoding,
          support: support,
          nsfw: nsfw,
          nsfwSummary: nsfwSummary,
          nsfwFlags: nsfwFlags,
          tags: tags,
          commentsPolicy: commentsPolicy,
          downloadEnabled: downloadEnabled,
          originallyPublishedAt: originallyPublishedAt,
          scheduleUpdate: scheduleUpdate,
          videoPasswords: videoPasswords,
        );

        await videoManageDatasource.updateVideo(
          videoUuid: upload.videoUuid!,
          videoUpdateParams: videoUpdateParams,
        );

        if (thumbnailFile != null && thumbnailFile.value != null) {
          await videoManageDatasource.updateVideoThumbnail(
            videoUuid: upload.videoUuid!,
            thumbnailFile: thumbnailFile.value!,
          );
        }

        if (chapters != null) {
          await videoManageDatasource.updateChapters(
            videoUuid: upload.videoUuid!,
            chapters: chapters.value ?? [],
          );
        }

        if (captions != null) {
          for (final entry in captions.entries) {
            final languageCode = entry.key;
            final captionPath = entry.value;

            if (captionPath == null) {
              try {
                await videoManageDatasource.deleteVideoCaption(
                  videoUuid: upload.videoUuid!,
                  languageCode: languageCode,
                );
              } on DioException catch (e) {
                if (e.response?.statusCode != HttpStatus.notFound) rethrow;
              }
            } else {
              await videoManageDatasource.updateVideoCaption(
                videoUuid: upload.videoUuid!,
                languageCode: languageCode,
                captionFile: File(captionPath),
              );
            }
          }
        }

        if (isManageFinished == true) {
          await deleteUpload(uploadId: uploadId, accountId: accountId);
        }

        break;

      default:
        break;
    }
  }

  Future<void> pauseUpload({
    required String uploadId,
    required int accountId,
  }) async {
    final upload = await getVideoUploadByUploadId(uploadId);

    if (upload.status == UploadStatus.inProgress) {
      await _updateVideoUploadSQL(
        uploadId: uploadId,
        accountId: accountId,
        status: Optional(UploadStatus.paused),
      );
    }
  }

  Future<void> cancelUpload({
    required String uploadId,
    required int accountId,
  }) async {
    final upload = await getVideoUploadByUploadId(uploadId);

    switch (upload.status) {
      case UploadStatus.inProgress:
        await videoManageDatasource.cancelResumableUpload(uploadId: uploadId);
        await _updateVideoUploadSQL(
          uploadId: uploadId,
          accountId: accountId,
          status: Optional(UploadStatus.canceled),
        );
        await deleteUpload(uploadId: uploadId, accountId: accountId);
      case UploadStatus.paused:
        await videoManageDatasource.cancelResumableUpload(uploadId: uploadId);
        await _updateVideoUploadSQL(
          uploadId: uploadId,
          accountId: accountId,
          status: Optional(UploadStatus.canceled),
        );
        await deleteUpload(uploadId: uploadId, accountId: accountId);
        break;
      case UploadStatus.completed:
      case UploadStatus.failed:
        if (upload.videoUuid != null) {
          await videoManageDatasource.deleteVideo(upload.videoUuid!);
        }
        await deleteUpload(uploadId: uploadId, accountId: accountId);
        break;
      case UploadStatus.notStarted:
        await _updateVideoUploadSQL(
          uploadId: uploadId,
          accountId: accountId,
          status: Optional(UploadStatus.canceled),
        );
        break;
      default:
        break;
    }
  }

  Future<void> deleteUpload({
    required String uploadId,
    required int accountId,
  }) async {
    final upload = await getVideoUploadByUploadId(uploadId);
    final File file = File(upload.filePath);
    if (await file.exists()) {
      await file.delete();
    }
    final dir = await getApplicationDocumentsDirectory();
    final savedPath = '${dir.path}/uploads/$uploadId';
    final directory = Directory(savedPath);
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
    await _deleteUploadSQL(uploadId);
    await _notifyChange(accountId);
  }

  Future<String> _saveThumbnail({
    required String uploadId,
    required File thumbnailFile,
  }) async {
    if (!await thumbnailFile.exists()) {
      throw Exception('The file does not exist: ${thumbnailFile.path}');
    }

    final dir = await getApplicationDocumentsDirectory();
    final savedPath = '${dir.path}/uploads/$uploadId/thumbnails';
    await Directory(savedPath).create(recursive: true);

    final fileName = 'thumb_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedFile = await thumbnailFile.copy('$savedPath/$fileName');

    return savedFile.path;
  }

  /// -------- UPLOAD DATASOURCE METHODS --------

  Future<void> _updateVideoFromUpload({
    required String uploadId,
    required int accountId,
  }) async {
    final upload = await getVideoUploadByUploadId(uploadId);

    if (upload.status != UploadStatus.completed || upload.videoUuid == null) {
      return;
    }

    await videoManageDatasource.updateVideo(
      videoUuid: upload.videoUuid!,
      videoUpdateParams: upload.toVideoUpdateParams(),
    );

    if (upload.thumbnailFilePath != null) {
      final thumbnailFile = File(upload.thumbnailFilePath!);
      if (await thumbnailFile.exists()) {
        await videoManageDatasource.updateVideoThumbnail(
          videoUuid: upload.videoUuid!,
          thumbnailFile: thumbnailFile,
        );
      } else {
        throw Exception('File not found: ${upload.thumbnailFilePath}');
      }
    }

    if (upload.chapters != null) {
      await videoManageDatasource.updateChapters(
        videoUuid: upload.videoUuid!,
        chapters: upload.chapters!,
      );
    }

    if (upload.captions != null) {
      for (final entry in upload.captions!.entries) {
        final languageCode = entry.key;
        final captionPath = entry.value;

        if (captionPath != null) {
          final captionFile = File(captionPath);
          if (await captionFile.exists()) {
            await videoManageDatasource.updateVideoCaption(
              videoUuid: upload.videoUuid!,
              languageCode: languageCode,
              captionFile: captionFile,
            );
          } else {
            throw Exception('File not found: $captionPath');
          }
        }
      }
    }

    if (upload.isManageFinished) {
      await deleteUpload(uploadId: uploadId, accountId: accountId);
    }
  }

  Future<String?> _uploadFileInChunks(
    File file, {
    required String uploadId,
    required int accountId,
    int? startOffset,
    required NotificationService notificationService,
  }) async {
    const int chunkSize = 512 * 512;
    RandomAccessFile? raf;

    try {
      final fileLength = await file.length();
      raf = await file.open();
      int offset = startOffset ?? 0;
      String? videoUuid;

      while (offset < fileLength) {
        final upload = await getVideoUploadByUploadId(uploadId);
        if (upload.status != UploadStatus.inProgress) return null;

        final end = (offset + chunkSize > fileLength)
            ? fileLength
            : offset + chunkSize;

        final int size = end - offset;

        await raf.setPosition(offset);
        final chunk = await raf.read(size);

        final uuid = await videoManageDatasource.uploadResumableChunk(
          uploadId: uploadId,
          chunkSize: chunkSize,
          chunkRange: 'bytes $offset-${end - 1}/$fileLength',
          chunk: chunk,
          isLastChunk: end == fileLength,
        );

        if (uuid != null && videoUuid == null) {
          videoUuid = uuid;
        }
        offset = end;

        notificationService.showUploadProgress(
          uploadId: uploadId,
          fileName: upload.name,
          progress: offset,
          maxProgress: fileLength,
        );

        UploadProgressManager().setProgress(uploadId, offset / fileLength);
      }

      if (videoUuid == null) {
        throw Exception('Upload failed, videoUuid is null');
      }

      return videoUuid;
    } catch (e) {
      await _updateVideoUploadSQL(
        uploadId: uploadId,
        accountId: accountId,
        status: Optional(UploadStatus.failed),
      );
      rethrow;
    } finally {
      await raf?.close();
    }
  }

  /// -------- SQL METHODS --------

  Future<void> _createVideoUploadSQL({required VideoUpload upload}) async {
    await db.insert(
      'VideoUpload',
      upload.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> _updateVideoUploadSQL({
    required String uploadId,
    required int accountId,
    bool? isManageFinished,
    Optional<UploadStatus?>? status,
    Optional<String?>? thumbnailFilePath,
    Optional<String?>? videoUuid,
    Optional<Map<String, String?>?>? captions,
    Optional<List<Chapter>?>? chapters,
    Optional<String?>? filename,
    Optional<int?>? category,
    int? channelId,
    int? commentsPolicy,
    Optional<String?>? description,
    bool? downloadEnabled,
    Optional<String?>? language,
    Optional<int?>? licence,
    String? name,
    bool? nsfw,
    List<int>? nsfwFlags,
    String? nsfwSummary,
    DateTime? originallyPublishedAt,
    int? privacy,
    Map<String, dynamic>? scheduleUpdate,
    Optional<String?>? support,
    List<String>? tags,
    List<String>? videoPasswords,
    bool? waitTranscoding,
  }) async {
    final Map<String, dynamic> updateMap = {};

    if (isManageFinished != null) {
      updateMap['isManageFinished'] = isManageFinished ? 1 : 0;
    }
    if (status != null) {
      updateMap['status'] = status.value?.index;
    }
    if (thumbnailFilePath != null) {
      updateMap['thumbnailFilePath'] = thumbnailFilePath.value;
    }
    if (videoUuid != null) updateMap['videoUuid'] = videoUuid.value;

    if (captions != null) {
      updateMap['captions'] = captions.value != null
          ? jsonEncode(captions.value)
          : null;
    }
    if (chapters != null) {
      updateMap['chapters'] = chapters.value != null
          ? jsonEncode(chapters.value!.map((c) => c.toJson()).toList())
          : null;
    }

    if (filename != null) updateMap['filename'] = filename.value;
    if (name != null) updateMap['name'] = name;
    if (channelId != null) updateMap['channelId'] = channelId;
    if (description != null) updateMap['description'] = description.value;
    if (privacy != null) updateMap['privacy'] = privacy;
    if (category != null) updateMap['category'] = category.value;
    if (licence != null) updateMap['licence'] = licence.value;
    if (language != null) updateMap['language'] = language.value;
    if (waitTranscoding != null) updateMap['waitTranscoding'] = waitTranscoding;
    if (support != null) updateMap['support'] = support.value;
    if (nsfw != null) updateMap['nsfw'] = nsfw;
    if (nsfwSummary != null) updateMap['nsfwSummary'] = nsfwSummary;
    if (nsfwFlags != null) updateMap['nsfwFlags'] = jsonEncode(nsfwFlags);
    if (tags != null) updateMap['tags'] = jsonEncode(tags);
    if (commentsPolicy != null) updateMap['commentsPolicy'] = commentsPolicy;
    if (downloadEnabled != null) updateMap['downloadEnabled'] = downloadEnabled;

    if (originallyPublishedAt != null) {
      updateMap['originallyPublishedAt'] = originallyPublishedAt
          .toIso8601String();
    }
    if (scheduleUpdate != null) {
      updateMap['scheduleUpdate'] = jsonEncode(scheduleUpdate);
    }
    if (videoPasswords != null) {
      updateMap['videoPasswords'] = jsonEncode(videoPasswords);
    }

    if (updateMap.isEmpty) return;

    await db.update(
      'VideoUpload',
      updateMap,
      where: 'uploadId = ?',
      whereArgs: [uploadId],
    );

    await _notifyChange(accountId);
  }

  Future<void> _deleteUploadSQL(String uploadId) async {
    await db.delete(
      'VideoUpload',
      where: 'uploadId = ?',
      whereArgs: [uploadId],
    );
  }

  Future<VideoUpload> getVideoUploadByUploadId(String uploadId) async {
    final results = await db.query(
      'VideoUpload',
      where: 'uploadId = ?',
      whereArgs: [uploadId],
      limit: 1,
    );

    if (results.isEmpty) {
      throw Exception('Upload not found: $uploadId');
    }

    return VideoUpload.fromMap(results.first);
  }

  Future<List<VideoUpload>> _getAllVideoUploadsByAccountId(
    int accountId,
  ) async {
    final results = await db.query(
      'VideoUpload',
      where: 'accountId = ?',
      whereArgs: [accountId],
    );
    return results.map((e) => VideoUpload.fromMap(e)).toList();
  }

  Future<void> pauseAllInProgressUploads() async {
    await db.update(
      'VideoUpload',
      {'status': UploadStatus.paused.index},
      where: 'status = ?',
      whereArgs: [UploadStatus.inProgress.index],
    );
  }
}
