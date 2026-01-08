import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ffmpeg_kit_flutter_new_min/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_min/ffmpeg_kit_config.dart';
import 'package:ffmpeg_kit_flutter_new_min/ffprobe_kit.dart';
import 'package:ffmpeg_kit_flutter_new_min/return_code.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:peertube/shared/shared.dart';

class VideoDownloadDatasource {
  final Dio dio;
  final NetworkService network;

  VideoDownloadDatasource({required this.dio, required this.network});

  Future<String> downloadPreviewImage({
    required String previewPath,
    required String? videoHost,
  }) async {
    final host = videoHost ?? await network.getHost();
    final url = buildUri(host, previewPath).toString();
    final dir = await getApplicationDocumentsDirectory();
    final fileName = previewPath.split('/').last;
    final filePath = '${dir.path}/$fileName';

    try {
      await dio.download(
        url,
        filePath,
        options: Options(responseType: ResponseType.bytes),
      );
      return filePath;
    } catch (e) {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
      rethrow;
    }
  }

  Future<String> downloadVideoFile({
    required int videoId,
    required int videoFileId,
    required String fileTitle,
    required bool audioOnly,
    required String saveDirectory,
    required int videoFileSize,
    required CancelToken cancelToken,
    required void Function(int received, int total) onReceiveProgress,
    String? videoHost,
  }) async {
    final host = videoHost ?? await network.getHost();
    final url = buildUri(host, 'download/videos/generate/$videoId').toString();

    final dir = Directory(saveDirectory);
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }

    final queryParameters = {
      'videoFileIds': [videoFileId],
    };

    final sanitizedTitle = fileTitle.replaceAll(RegExp(r'[\\/:"*?<>|]+'), '_');
    final filePath = File('$saveDirectory/$sanitizedTitle.mp4').path;

    try {
      double remuxPercentage = 0.05;
      double downloadPercentage = 0.95;

      await dio.download(
        url,
        filePath,
        cancelToken: cancelToken,
        queryParameters: queryParameters,
        onReceiveProgress: (received, total) {
          final adjustedReceived =
              (received / videoFileSize * downloadPercentage * videoFileSize)
                  .toInt();
          onReceiveProgress(adjustedReceived, videoFileSize);
        },
        options: Options(responseType: ResponseType.bytes),
      );

      final remuxedFile = await _remuxFileWithFfmpegKit(
        filePath,
        onProgress: (ratio) {
          final downloadCompleted = (downloadPercentage * videoFileSize)
              .toInt();
          final remuxProgress = (ratio * remuxPercentage * videoFileSize)
              .toInt();
          final totalProgress = downloadCompleted + remuxProgress;
          onReceiveProgress(totalProgress, videoFileSize);
        },
      );
      return remuxedFile;
    } catch (e) {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
      rethrow;
    }
  }

  Future<bool> _isAudioOnly(String path) async {
    final session = await FFprobeKit.getMediaInformation(path);
    final info = session.getMediaInformation();

    if (info == null) return false;

    final streams = info.getStreams();

    final hasVideo = streams.any((stream) {
      final props = stream.getAllProperties();
      final type = props?['codec_type'];
      return type == 'video';
    });

    return !hasVideo;
  }

  Future<String> _remuxFileWithFfmpegKit(
    String inputPath, {
    void Function(double ratio)? onProgress,
  }) async {
    final dir = p.dirname(inputPath);
    final base = p.basenameWithoutExtension(inputPath);
    final ext = p.extension(inputPath);
    final outputPath = p.join(dir, '${base}_remux$ext');

    try {
      final isAudio = await _isAudioOnly(inputPath);

      final probe = await FFprobeKit.getMediaInformation(inputPath);
      final info = probe.getMediaInformation();
      final durationStr = info?.getDuration();
      final durationMs = durationStr != null
          ? (double.tryParse(durationStr) ?? 0) * 1000
          : 0.0;

      final command = isAudio
          ? '-i "$inputPath" -c copy "$outputPath"'
          : '-i "$inputPath" -map 0 -c copy -movflags +faststart "$outputPath"';

      FFmpegKitConfig.enableStatisticsCallback((stats) {
        if (durationMs > 0 && onProgress != null) {
          final timeMs = stats.getTime();
          final ratio = (timeMs / durationMs).clamp(0.0, 1.0);
          onProgress(ratio);
        }
      });

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode) && await File(outputPath).exists()) {
        await File(inputPath).delete();
        await File(outputPath).rename(inputPath);
        return inputPath;
      } else {
        final logs = await session.getAllLogsAsString();
        throw Exception('FFmpeg remuxing failed: $logs');
      }
    } catch (e) {
      final inputFile = File(inputPath);
      final outputFile = File(outputPath);

      if (await inputFile.exists()) {
        await inputFile.delete();
      }
      if (await outputFile.exists()) {
        await outputFile.delete();
      }

      rethrow;
    }
  }
}
