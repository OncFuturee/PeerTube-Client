import 'dart:io';

import 'package:dio/dio.dart';
import 'package:peertube/features/video/captions/captions_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoCaptionsDatasource {
  final NetworkService network;
  final HttpService httpService;

  VideoCaptionsDatasource({required this.network, required this.httpService});

  Future<List<Captions>> fetchCaptions(String videoUuid) async {
    final path = await network.getApiUrl('/videos/$videoUuid/captions');
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<Captions>((json) {
      try {
        return Captions.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing captions: $e');
      }
    }).toList();
  }

  Future<void> generateCaption(
    String videoId, {
    bool forceTranscription = false,
  }) async => await httpService.post(
    path: await network.getApiUrl(
      '/videos/$videoId/captions/generate',
      localAccountAllowed: false,
    ),
    body: {'forceTranscription': forceTranscription},
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<void> updateCaption({
    required String videoId,
    required String captionLanguage,
    required File captionFile,
  }) async {
    final fileExtension = captionFile.path.split('.').last;
    await httpService.put(
      path: await network.getApiUrl(
        '/videos/$videoId/captions/$captionLanguage',
        localAccountAllowed: false,
      ),
      body: FormData.fromMap({
        'captionFile': await MultipartFile.fromFile(
          captionFile.path,
          filename: 'caption.$fileExtension',
          contentType: DioMediaType('text', fileExtension),
        ),
      }),
      expectedStatusCode: HttpStatus.noContent,
    );
  }

  Future<void> deleteCaption({
    required String videoId,
    required String captionLanguage,
  }) async => await httpService.delete(
    path: await network.getApiUrl(
      '/videos/$videoId/captions/$captionLanguage',
      localAccountAllowed: false,
    ),
    expectedStatusCode: HttpStatus.noContent,
  );
}
