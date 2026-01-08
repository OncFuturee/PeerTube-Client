import 'dart:io';

import 'package:peertube/features/video/download/video_download_model.dart';
import 'package:sqflite/sqflite.dart';

class VideoDownloadService {
  final Database db;
  VideoDownloadService({required this.db});

  Future<int> addDownload(DownloadEntry entry) async {
    return await db.insert('DownloadEntry', entry.toMap());
  }

  Future<DownloadEntry?> getDownload(int id) async {
    final maps = await db.query(
      'DownloadEntry',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return DownloadEntry.fromMap(maps.first);
    }
    return null;
  }

  Future<DownloadEntry?> getDownloadByVideoUuid(
    String videoUuid,
    int accountId,
  ) async {
    final maps = await db.query(
      'DownloadEntry',
      where: 'videoDownloadedUuid = ? AND accountId = ?',
      whereArgs: [videoUuid, accountId],
    );
    if (maps.isNotEmpty) {
      return DownloadEntry.fromMap(maps.first);
    }
    return null;
  }

  Future<List<DownloadEntry>> getAllDownloads() async {
    final maps = await db.query('DownloadEntry');
    return maps.map((e) => DownloadEntry.fromMap(e)).toList();
  }

  Future<int> updateDownload(DownloadEntry entry) async {
    return await db.update(
      'DownloadEntry',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  Future<int> deleteDownload(int id) async {
    final entry = await getDownload(id);
    if (entry != null) {
      if (entry.previewPath != null && entry.previewPath!.isNotEmpty) {
        final previewFile = File(entry.previewPath!);
        if (await previewFile.exists()) {
          await previewFile.delete();
        }
      }
      if (entry.filePath.isNotEmpty) {
        final videoFile = File(entry.filePath);
        if (await videoFile.exists()) {
          await videoFile.delete();
        }
      }
    }
    return await db.delete('DownloadEntry', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> exists(String id) async {
    final maps = await db.query(
      'DownloadEntry',
      where: 'id = ?',
      whereArgs: [id],
    );
    return maps.isNotEmpty;
  }

  Future<void> cleanOrphanDownloads() async {
    final entries = await db.query('DownloadEntry');
    for (final entry in entries) {
      final filePath = entry['filePath'] as String;
      final file = File(filePath);
      if (!await file.exists()) {
        await db.delete(
          'DownloadEntry',
          where: 'id = ?',
          whereArgs: [entry['id']],
        );
      }
    }
  }

  // Future<void> downloadAndTrack({
  //   required VideoAbstract video,
  //   required int accountId,
  //   required int videoFileId,
  //   required int videoFileSize,
  //   required String savePath,
  // }) async {
  //   DownloadEntry entry = DownloadEntry(
  //     id: null, // Ensure id is nullable or set to null if required by your model
  //     accountId: accountId,
  //     status: DownloadStatus.notStarted,
  //     downloadedAt: DateTime.now(),
  //     videoDownloadedUuid: video.uuid,
  //     title: video.name,
  //     views: video.views,
  //     thumbnailUrl: video.thumbnailPath ?? '',
  //     videoUrl: video.url?.toString() ?? '',
  //     filePath: '',
  //     description: video.description,
  //     channelName: video.channel.displayName,
  //   );
  //   try {
  //     final insertedId = await startDownload(entry);
  //     entry = entry.copyWith(id: insertedId, status: DownloadStatus.inProgress);
  //     await updateDownload(entry);

  //     final filePath = await datasource.downloadVideoFile(
  //       videoId: video.id,
  //       videoFileId: videoFileId,
  //       fileTitle: video.name,
  //       saveDirectory: savePath,
  //       onReceiveProgress: (received, _) {
  //         final progress = videoFileSize > 0 ? received / videoFileSize : 0.0;
  //         log.info(
  //           'Download progress for download ${entry.id}: ${progress.toStringAsFixed(2)}',
  //         );
  //         DownloadProgressManager().setProgress(entry.id!, progress);
  //       },
  //     );
  //     DownloadProgressManager().setProgress(entry.id!, 1.0);
  //     updateDownload(
  //       entry.copyWith(status: DownloadStatus.completed, filePath: filePath),
  //     );
  //   } catch (e) {
  //     if (entry.id != null) {
  //       DownloadProgressManager().setProgress(entry.id!, 0.0);
  //     }
  //     await updateDownload(
  //       entry.copyWith(
  //         status: DownloadStatus.failed,
  //         errorMessage: e.toString(),
  //       ),
  //     );
  //     rethrow;
  //   }
  // }
}
