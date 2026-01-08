import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:peertube/features/video/chapters/chapters.dart';
import 'package:peertube/features/video/manage/video_update_params_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoManageDatasource {
  final NetworkService network;
  final HttpService httpService;

  VideoManageDatasource({required this.network, required this.httpService});

  Future<void> deleteVideo(String videoId) async => await httpService.delete(
    path: (await network.getApiUrl(
      '/videos/$videoId',
      localAccountAllowed: false,
    )),
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<String?> initResumableUpload({
    required int contentLength,
    required String contentType,
    required String filename,
    required String name,
    required int channelId,
    File? thumbnailFile,
  }) async {
    final path = await network.getApiUrl(
      '/videos/upload-resumable',
      localAccountAllowed: false,
    );
    final response = await httpService.post(
      path: path,
      headers: {
        'X-Upload-Content-Length': contentLength.toString(),
        'X-Upload-Content-Type': contentType,
        HttpHeaders.contentTypeHeader: 'application/json',
      },
      body: {'filename': filename, 'name': name, 'channelId': channelId},
      expectedStatusCode: HttpStatus.created,
    );

    return response.headers['location']?.first;
  }

  Future<String?> uploadResumableChunk({
    required String uploadId,
    required int chunkSize,
    required String chunkRange,
    required Uint8List chunk,
    required isLastChunk,
  }) async {
    final headers = {
      HttpHeaders.contentLengthHeader: chunkSize,
      HttpHeaders.contentRangeHeader: chunkRange,
      HttpHeaders.contentTypeHeader: 'application/octet-stream',
    };

    final response = await httpService.put(
      path: await network.getApiUrl('/videos/upload-resumable'),
      queryParameters: {'upload_id': uploadId},
      headers: headers,
      body: chunk,
      expectedStatusCode: isLastChunk ? HttpStatus.ok : 308,
    );
    try {
      return response.data['video']['uuid'];
    } catch (e) {
      return null;
    }
  }

  Future<void> cancelResumableUpload({required String uploadId}) async =>
      await httpService.delete(
        path: await network.getApiUrl('/videos/upload-resumable'),
        queryParameters: {'upload_id': uploadId},
        expectedStatusCode: HttpStatus.noContent,
      );

  Future<int> resumeUpload({
    required String uploadId,
    required int fileSize,
  }) async {
    final path = await network.getApiUrl('/videos/upload-resumable');
    final headers = {
      HttpHeaders.contentLengthHeader: 0,
      HttpHeaders.contentRangeHeader: 'bytes */$fileSize',
      HttpHeaders.contentTypeHeader: 'application/octet-stream',
    };
    final response = await httpService.put(
      path: path,
      queryParameters: {'upload_id': uploadId},
      headers: headers,
      expectedStatusCode: 308,
    );

    final range = response.headers[HttpHeaders.rangeHeader]?.first;
    if (range != null) {
      final match = RegExp(r'bytes=0-(\d+)').firstMatch(range);
      if (match != null) {
        final lastByte = int.parse(match.group(1)!);
        return lastByte + 1;
      }
    }
    return 0;
  }

  Future<void> updateVideo({
    required String videoUuid,
    required VideoUpdateParams videoUpdateParams,
  }) async {
    await httpService.put(
      path: await network.getApiUrl(
        '/videos/$videoUuid',
        localAccountAllowed: false,
      ),
      body: videoUpdateParams.toMap(),
      expectedStatusCode: HttpStatus.noContent,
    );
  }

  Future<void> updateVideoThumbnail({
    required String videoUuid,
    required File? thumbnailFile,
  }) async {
    final fileExtension = thumbnailFile?.path.split('.').last;

    final formData = FormData.fromMap({
      'thumbnailfile': thumbnailFile == null
          ? null
          : await MultipartFile.fromFile(
              thumbnailFile.path,
              filename: 'image.$fileExtension',
              contentType: DioMediaType('image', fileExtension!),
            ),
    });

    await httpService.put(
      headers: {
        HttpHeaders.contentTypeHeader: Headers.multipartFormDataContentType,
      },
      path: await network.getApiUrl(
        '/videos/$videoUuid',
        localAccountAllowed: false,
      ),
      body: formData,
      expectedStatusCode: HttpStatus.noContent,
    );
  }

  Future<void> updateChapters({
    required String videoUuid,
    required List<Chapter> chapters,
  }) async => await httpService.put(
    path: await network.getApiUrl('/videos/$videoUuid/chapters'),
    body: {'chapters': chapters.map((c) => c.toJson()).toList()},
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<void> updateVideoCaption({
    required String videoUuid,
    required String languageCode,
    required File captionFile,
  }) async => await httpService.put(
    path: await network.getApiUrl('/videos/$videoUuid/captions/$languageCode'),
    body: FormData.fromMap({
      'captionfile': await MultipartFile.fromFile(captionFile.path),
    }),
    headers: {
      HttpHeaders.contentTypeHeader: Headers.multipartFormDataContentType,
    },
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<void> deleteVideoCaption({
    required String videoUuid,
    required String languageCode,
  }) async => await httpService.delete(
    path: await network.getApiUrl('/videos/$videoUuid/captions/$languageCode'),
    expectedStatusCode: HttpStatus.noContent,
  );
}
