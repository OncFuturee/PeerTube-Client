import 'dart:io';

import 'package:dio/dio.dart';
import 'package:peertube/features/channel/channel_model.dart';
import 'package:peertube/features/channel/collaborator_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoChannelDatasource {
  final NetworkService network;
  final HttpService httpService;

  VideoChannelDatasource({required this.network, required this.httpService});

  Future<VideoChannelDetails> fetchVideoChannel(String channelHandle) async {
    final response = await httpService.get(
      path: (await network.getApiUrl('/video-channels/$channelHandle')),
      expectedStatusCode: HttpStatus.ok,
    );

    try {
      return VideoChannelDetails.fromJson(response.data);
    } catch (e) {
      throw Exception('Error parsing video channel: $e');
    }
  }

  Future<int> createVideoChannel({
    required String displayName,
    required String name,
    String? description,
    String? support,
  }) async {
    final response = await httpService.post(
      path: (await network.getApiUrl(
        '/video-channels/',
        localAccountAllowed: false,
      )),
      body: {
        'displayName': displayName,
        'name': name,
        if (description != null) 'description': description,
        if (support != null) 'support': support,
      },
      expectedStatusCode: HttpStatus.ok,
    );
    return response.data['videoChannel']['id'] as int;
  }

  Future<void> updateVideoChannel({
    required String channelHandle,
    required String? displayName,
    required String? description,
    required String? support,
    bool? bulkVideosSupportUpdate,
  }) async => await httpService.put(
    path: (await network.getApiUrl(
      '/video-channels/$channelHandle',
      localAccountAllowed: false,
    )),
    body: {
      'displayName': displayName,
      'description': description,
      'support': support,
      if (bulkVideosSupportUpdate != null)
        'bulkVideosSupportUpdate': bulkVideosSupportUpdate,
    },
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<void> deleteVideoChannel(String channelHandle) async =>
      await httpService.delete(
        path: (await network.getApiUrl(
          '/video-channels/$channelHandle',
          localAccountAllowed: false,
        )),
        expectedStatusCode: HttpStatus.noContent,
      );
  Future<List<ActorImage>> _uploadChannelImage({
    required String channelHandle,
    required File imageFile,
    required String imageType,
  }) async {
    try {
      final fileExtension = imageFile.path.split('.').last;
      final response = await httpService.post(
        path: await network.getApiUrl(
          '/video-channels/$channelHandle/$imageType/pick',
          localAccountAllowed: false,
        ),
        body: FormData.fromMap({
          imageType == 'avatar'
              ? 'avatarfile'
              : 'bannerfile': await MultipartFile.fromFile(
            imageFile.path,
            filename: 'image.$fileExtension',
            contentType: DioMediaType('image', fileExtension),
          ),
        }),
        expectedStatusCode: HttpStatus.ok,
      );

      final imageKey = imageType == 'avatar' ? 'avatars' : 'banners';
      return response.data[imageKey].map<ActorImage>((json) {
        try {
          return ActorImage.fromJson(json);
        } catch (e) {
          throw Exception('Error parsing $imageType data: $e');
        }
      }).toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == HttpStatus.requestEntityTooLarge) {
        throw FileTooLargeException();
      }
      rethrow;
    }
  }

  Future<void> _deleteChannelImage({
    required String channelHandle,
    required String imageType,
  }) async => await httpService.delete(
    path: await network.getApiUrl(
      '/video-channels/$channelHandle/$imageType',
      localAccountAllowed: false,
    ),
    expectedStatusCode: HttpStatus.noContent,
  );

  Future<List<ActorImage>> updateVideoChannelAvatar({
    required String channelHandle,
    required File avatarFile,
  }) async => _uploadChannelImage(
    channelHandle: channelHandle,
    imageFile: avatarFile,
    imageType: 'avatar',
  );

  Future<void> deleteVideoChannelAvatar({
    required String channelHandle,
  }) async =>
      _deleteChannelImage(channelHandle: channelHandle, imageType: 'avatar');

  Future<List<ActorImage>> updateVideoChannelBanner({
    required String channelHandle,
    required File bannerFile,
  }) async => _uploadChannelImage(
    channelHandle: channelHandle,
    imageFile: bannerFile,
    imageType: 'banner',
  );

  Future<void> deleteVideoChannelBanner({
    required String channelHandle,
  }) async =>
      _deleteChannelImage(channelHandle: channelHandle, imageType: 'banner');

  Future<List<Collaborator>> fetchCollaborators(String channelHandle) async {
    final path = await network.getApiUrl(
      '/video-channels/$channelHandle/collaborators',
    );
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<Collaborator>((json) {
      try {
        return Collaborator.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing collaborator: $e');
      }
    }).toList();
  }

  Future<void> deleteCollaborators({
    required String channelHandle,
    required int collaboratorId,
  }) async => await httpService.delete(
    path: await network.getApiUrl(
      '/video-channels/$channelHandle/collaborators/$collaboratorId',
    ),
    expectedStatusCode: HttpStatus.noContent,
  );
}
