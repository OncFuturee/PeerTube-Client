import 'dart:io';

import 'package:dio/dio.dart';

import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/shared/shared.dart';

class PlaylistDatasource {
  final NetworkService network;
  final HttpService httpService;

  PlaylistDatasource({required this.network, required this.httpService});

  Future<List<Playlist>> fetchPlaylists(PlaylistParams? commonParams) async =>
      _fetchPlaylistLists(commonParams, '/video-playlists');

  Future<List<Playlist>> fetchPlaylistsFromAccount(
    String accountHandle, {
    PlaylistParams? commonParams,
  }) async => _fetchPlaylistLists(
    commonParams,
    '/accounts/$accountHandle/video-playlists',
  );

  Future<List<Playlist>> fetchPlaylistsFromChannel(
    String channelHandle, {
    PlaylistParams? commonParams,
  }) async => _fetchPlaylistLists(
    commonParams,
    '/video-channels/$channelHandle/video-playlists',
  );

  Future<Playlist> fetchPlaylist(String playlistUuid) async {
    final response = await httpService.get(
      path: (await network.getApiUrl('/video-playlists/$playlistUuid')),
    );

    dynamic playlitJson = response.data;

    try {
      return Playlist.fromJson(playlitJson);
    } catch (e) {
      throw Exception('An error has occurred : $e');
    }
  }

  Future<List<VideoPlaylistElement>> fetchPlaylistVideos(
    String playlistUuid, {
    int? start,
    int? count,
  }) async {
    final Map<String, dynamic> queryParams = {'count': count, 'start': start};

    final Response response = await httpService.get(
      path: (await network.getApiUrl('/video-playlists/$playlistUuid/videos')),
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<VideoPlaylistElement>((json) {
      try {
        return VideoPlaylistElement.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing playlist element: $e');
      }
    }).toList();
  }

  Future<Map<int, List<PlaylistElement>>> checkVideoExistsInPlaylist(
    List<int> videoIds,
  ) async {
    final queryParams = {'videoIds': videoIds.join(',')};

    final response = await httpService.get(
      path: (await network.getApiUrl('/users/me/video-playlists/videos-exist')),
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    try {
      final elementsJson = response.data as Map<String, dynamic>;

      final Map<int, List<PlaylistElement>> elements = {};

      for (final videoId in videoIds) {
        final elementList = elementsJson[videoId.toString()] as List<dynamic>?;

        elements[videoId] =
            elementList?.map((e) => PlaylistElement.fromJson(e)).toList() ?? [];
      }

      return elements;
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<int> createPlaylist({
    required String displayName,
    required PlaylistPrivacy privacy,
    String? thumbnailPath,
    String? description,
    int? videoChannelId,
  }) async {
    final body = {
      'displayName': displayName,
      'privacy': privacy.value,
      if (thumbnailPath != null) 'thumbnailPath': thumbnailPath,
      if (description?.isNotEmpty == true) 'description': description,
      if (videoChannelId != null) 'videoChannelId': videoChannelId,
    };

    final response = await httpService.post(
      path: (await network.getApiUrl('/video-playlists')),
      body: body,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['videoPlaylist']['id'];
  }

  Future<void> updatePlaylist({
    required int playlistId,
    String? displayName,
    PlaylistPrivacy? privacy,
    String? thumbnailPath,
    String? description,
    int? videoChannelId,
  }) async {
    final body = {
      if (displayName != null) 'displayName': displayName,
      if (privacy != null) 'privacy': privacy.value,
      if (thumbnailPath != null) 'thumbnailPath': thumbnailPath,
      if (description?.isNotEmpty == true) 'description': description,
      if (videoChannelId != null) 'videoChannelId': videoChannelId,
    };

    await httpService.put(
      path: (await network.getApiUrl('/video-playlists/$playlistId')),
      body: body,
      expectedStatusCode: 204,
    );
  }

  Future<int> addVideoInPlaylist({
    required int playlistId,
    required int videoId,
    int? startTimestamp,
    int? stopTimestamp,
  }) async {
    final body = {
      'videoId': videoId,
      if (startTimestamp != null) 'startTimestamp': startTimestamp,
      if (stopTimestamp != null) 'stopTimestamp': stopTimestamp,
    };

    final response = await httpService.post(
      path: (await network.getApiUrl('/video-playlists/$playlistId/videos')),
      body: body,
    );

    return response.data['videoPlaylistElement']['id'];
  }

  Future<void> updatePlaylistElement({
    required int playlistId,
    required int playlistElementId,
    required int startTimestamp,
    required int stopTimestamp,
  }) async {
    final formData = {
      'startTimestamp': startTimestamp,
      'stopTimestamp': stopTimestamp,
    };

    await httpService.put(
      path: (await network.getApiUrl(
        '/video-playlists/$playlistId/videos/$playlistElementId',
      )),
      body: formData,
      expectedStatusCode: 204,
    );
  }

  Future<void> reorderPlaylist({
    required int playlistId,
    required int startPosition,
    required int insertAfterPosition,
    required int reorderLength,
  }) async {
    final formData = {
      'startPosition': startPosition,
      'insertAfterPosition': insertAfterPosition,
      'reorderLength': reorderLength,
    };

    await httpService.post(
      path: (await network.getApiUrl(
        '/video-playlists/$playlistId/videos/reorder',
      )),
      body: formData,
      expectedStatusCode: 204,
    );
  }

  Future<void> deletePlaylist(int playlistId) async => await httpService.delete(
    path: (await network.getApiUrl('/video-playlists/$playlistId')),
    expectedStatusCode: 204,
  );

  Future<void> deleteVideoFromPlaylist(
    int playlistId,
    int playlistElementId,
  ) async => await httpService.delete(
    path: (await network.getApiUrl(
      '/video-playlists/$playlistId/videos/$playlistElementId',
    )),
    expectedStatusCode: 204,
  );

  Future<List<Playlist>> _fetchPlaylistLists(
    PlaylistParams? commonParams,
    String path,
  ) async {
    final params = commonParams ?? const PlaylistParams();
    final queryParams = params.toJson();

    final response = await httpService.get(
      path: (await network.getApiUrl(path)),
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<Playlist>((json) {
      try {
        return Playlist.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing playlist: $e');
      }
    }).toList();
  }
}
