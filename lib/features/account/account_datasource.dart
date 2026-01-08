import 'dart:io';

import 'package:peertube/features/account/account_model.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/shared/shared.dart';

class AccountDatasource {
  final NetworkService network;
  final HttpService httpService;

  AccountDatasource({required this.network, required this.httpService});

  Future<AccountDetails> fetchAccount(String accountHandle) async {
    final path = await network.getApiUrl('/accounts/$accountHandle');
    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    try {
      return AccountDetails.fromJson(response.data);
    } catch (e) {
      throw Exception('Error parsing account: $e');
    }
  }

  Future<List<VideoChannelDetails>> fetchVideoChannels(
    String name, {
    ChannelParams? commonParams,
  }) async {
    final ChannelParams params = commonParams ?? const ChannelParams();
    final Map<String, dynamic> queryParams = params.toJson();

    final path = await network.getApiUrl('/accounts/$name/video-channels');
    final response = await httpService.get(
      path: path,
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<VideoChannelDetails>((json) {
      try {
        return VideoChannelDetails.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing video: $e');
      }
    }).toList();
  }

  Future<int> getTotalVideoChannels(String channelHandle) async {
    const AccountParams params = AccountParams(count: 0);
    final Map<String, dynamic> queryParams = params.toJson();

    final path = await network.getApiUrl(
      '/accounts/$channelHandle/video-channels',
    );
    final response = await httpService.get(
      path: path,
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['total'];
  }
}
