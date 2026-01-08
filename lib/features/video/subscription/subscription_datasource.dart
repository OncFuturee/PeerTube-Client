import 'dart:io';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/video/video_datasource.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class SubscriptionDatasource {
  final Future<ConnectedAccountSQL> asyncAccount;
  final HttpService httpService;
  final VideoDatasource videoDatasource;

  final subscriptionPath = '/users/me/subscriptions';

  SubscriptionDatasource({
    required this.asyncAccount,
    required this.httpService,
    required this.videoDatasource,
  });

  Future<List<VideoChannelDetails>> fetchChannelSubscriptions(
    ChannelParams params,
  ) async {
    final account = await asyncAccount;
    if (account.isLocal) return [];

    final response = await httpService.get(
      path: account.getApiBaseUrl(subscriptionPath),
      queryParameters: params.toJson(),
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<VideoChannelDetails>((json) {
      try {
        return VideoChannelDetails.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing video channel: $e');
      }
    }).toList();
  }

  Future<List<Video>> fetchVideoSubscriptions({
    VideoParams? videoParams,
  }) async => videoDatasource.fetchVideos(
    '$subscriptionPath/videos',
    commonParams: videoParams,
  );

  Future<void> addSubscription(String subscriptionHandle) async =>
      await httpService.post(
        path: (await asyncAccount).getApiBaseUrl(subscriptionPath),
        body: {'uri': subscriptionHandle},
        expectedStatusCode: HttpStatus.noContent,
      );

  Future<void> deleteSubscription(String subscriptionHandle) async =>
      httpService.delete(
        path: (await asyncAccount).getApiBaseUrl(
          '$subscriptionPath/$subscriptionHandle',
        ),
        expectedStatusCode: HttpStatus.noContent,
      );

  Future<Map<String, bool>> checkSubscription(List<String> uris) async {
    final response = await httpService.get(
      path: (await asyncAccount).getApiBaseUrl('$subscriptionPath/exist'),
      queryParameters: {'uris': uris},
    );

    final data = response.data as Map<String, dynamic>;
    return data.map((key, value) => MapEntry(key, value as bool));
  }
}
