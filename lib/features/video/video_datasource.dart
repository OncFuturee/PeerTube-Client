import 'dart:io';

import 'package:peertube/features/video/chapters/chapter_model.dart';
import 'package:peertube/features/video/storyboards/storyboard_model.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoDatasource {
  static const videoPath = '/videos';
  final NetworkService network;
  final HttpService httpService;

  VideoDatasource({required this.network, required this.httpService});

  Future<List<Video>> fetchVideos(
    String path, {
    VideoParams? commonParams,
  }) async {
    final VideoParams params = commonParams ?? const VideoParams();
    final Map<String, dynamic> queryParams = params.toJson();

    final url = await network.getApiUrl(path);
    final response = await httpService.get(
      path: url,
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<Video>((json) {
      try {
        return Video.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing video: $e');
      }
    }).toList();
  }

  Future<VideoDetails> fetchVideoFromHost({
    required String videoUuid,
    required String host,
  }) async {
    final path = buildUri(host, '/api/v1$videoPath/$videoUuid').toString();
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return VideoDetails.fromJson(response.data);
  }

  Future<VideoDetails> fetchVideo(String videoUuid) async {
    final path = await network.getApiUrl('$videoPath/$videoUuid');
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return VideoDetails.fromJson(response.data);
  }

  Future<List<Chapter>> fetchChapters(String videoUuid) async {
    final path = await network.getApiUrl('$videoPath/$videoUuid/chapters');
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['chapters'].map<Chapter>((json) {
      try {
        return Chapter.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing chapter: $e');
      }
    }).toList();
  }

  Future<List<Storyboard>> fetchStoryboards(String videoUuid) async {
    final path = await network.getApiUrl('$videoPath/$videoUuid/storyboards');
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['storyboards'].map<Storyboard>((json) {
      try {
        return Storyboard.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing storyboard: $e');
      }
    }).toList();
  }

  Future<void> notifyUserIsWatching({
    required String videoUuid,
    required int currentTime,
    String? sessionId,
    String? viewEvent,
  }) async => await httpService.post(
    path: (await network.getApiUrl('/videos/$videoUuid/views')),
    body: {
      'currentTime': currentTime,
      if (sessionId != null) 'sessionId': sessionId,
      if (viewEvent != null) 'viewEvent': viewEvent,
      'client': 'PeerTube App',
      'device': 'mobile',
      'operatingSystem': Platform.isIOS ? 'iOS' : 'Android',
    },
    expectedStatusCode: 204,
  );

  Future<Map<String, String>> _fetchVideoMetadata(String endpoint) async {
    final response = await httpService.get(
      path: await network.getApiUrl('$videoPath/$endpoint'),
      expectedStatusCode: HttpStatus.ok,
    );
    return Map<String, String>.from(response.data);
  }

  Future<Map<String, String>> fetchVideoPrivacies() =>
      _fetchVideoMetadata('privacies');

  Future<Map<String, String>> fetchVideoCategories() =>
      _fetchVideoMetadata('categories');

  Future<Map<String, String>> fetchVideoLicences() =>
      _fetchVideoMetadata('licences');

  Future<Map<String, String>> fetchVideoLanguages() =>
      _fetchVideoMetadata('languages');
}
