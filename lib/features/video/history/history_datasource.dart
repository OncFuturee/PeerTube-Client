import 'dart:io';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class HistoryDatasource {
  final Future<ConnectedAccountSQL> asyncAccount;
  final HttpService httpService;

  HistoryDatasource({required this.asyncAccount, required this.httpService});

  Future<List<Video>> fetchHistory({HistoryParams? commonParams}) async {
    final account = await asyncAccount;

    final HistoryParams params = commonParams ?? const HistoryParams();
    final Map<String, dynamic> queryParams = params.toJson();

    final response = await httpService.get(
      path: account.getApiBaseUrl('/users/me/history/videos'),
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

  Future<void> deleteHistoryElement(int videoId) async =>
      await httpService.delete(
        path: (await asyncAccount).getApiBaseUrl(
          'users/me/history/videos/$videoId',
        ),
        expectedStatusCode: HttpStatus.ok,
      );

  Future<void> clearHistory({DateTime? beforeDate}) async {
    final account = await asyncAccount;
    final body = {if (beforeDate != null) 'beforeDate': beforeDate};

    await httpService.post(
      path: account.getApiBaseUrl('/users/me/history/videos/remove'),
      body: body,
      expectedStatusCode: 204,
    );
  }
}
