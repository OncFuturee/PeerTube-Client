import 'dart:io';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/notification/notification_model.dart';
import 'package:peertube/shared/shared.dart';

class NotificationDatasource {
  final Future<ConnectedAccountSQL> asyncAccount;
  final HttpService httpService;

  final notificationPath = '/users/me/notifications';

  NotificationDatasource({
    required this.asyncAccount,
    required this.httpService,
  });

  Future<List<UserNotification>> fetchNotifications(
    NotificationParams params,
  ) async {
    final account = (await asyncAccount);
    if (account.isLocal) return [];
    final response = await httpService.get(
      path: account.getApiBaseUrl(notificationPath),
      queryParameters: params.toJson(),
      expectedStatusCode: HttpStatus.ok,
    );

    return List<UserNotification>.from(
      response.data['data'].map((json) {
        try {
          return UserNotification.fromJson(json);
        } catch (e) {
          throw Exception('Error parsing notification: $e');
        }
      }),
    );
  }

  Future<void> markAsRead({required List<int> ids}) async {
    var data = {'ids': ids};
    await httpService.post(
      path: (await asyncAccount).getApiBaseUrl('$notificationPath/read'),
      body: data,
      expectedStatusCode: HttpStatus.noContent,
    );
  }

  Future<void> markAllAsRead() async => await httpService.post(
    path: (await asyncAccount).getApiBaseUrl('$notificationPath/read-all'),
    expectedStatusCode: HttpStatus.noContent,
  );
}
