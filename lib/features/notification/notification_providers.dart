import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/notification/notification_datasource.dart';
import 'package:peertube/features/notification/notification_model.dart';
import 'package:peertube/features/notification/socket.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationDatasource notificationDatasource(Ref ref) {
  return NotificationDatasource(
    asyncAccount: ref.watch(currentConnectedAccountProvider.future),
    httpService: ref.watch(httpServiceProvider),
  );
}

@Riverpod(keepAlive: true)
Stream<MapEntry<NotificationEvent, UserNotification?>> notificationsStream(
  Ref ref,
) async* {
  final account = await ref.watch(currentConnectedAccountProvider.future);

  final socket = PeerTubeSocket(
    account: account,
    authService: ref.watch(authServiceProvider),
  );

  final stream = await socket.getMyNotificationsSocket();

  ref.onDispose(() {
    socket.dispose();
  });

  yield* stream;
}

@Riverpod(keepAlive: true)
class MyNotifications extends _$MyNotifications {
  NotificationParams? _params;

  @override
  List<UserNotification> build() {
    state = [];
    _params ??= NotificationParams(
      unread: true,
      typeOneOf: [
        UserNotificationType.newVideoFromSubscription,
        UserNotificationType.newLiveFromSubscription,
      ],
    );

    ref.listen(notificationsStreamProvider, (previous, next) {
      next.whenData((entry) {
        if (entry.key == NotificationEvent.newNotification &&
            entry.value != null) {
          final newNotification = entry.value!;
          if (!newNotification.read) {
            state = [newNotification, ...state];
          }
        }
      });
    });

    _loadNotifications();

    return state;
  }

  Future<void> _loadNotifications() async => state = await ref
      .read(notificationDatasourceProvider)
      .fetchNotifications(_params!);

  Future<void> markAsRead(List<int> ids) async {
    await ref.read(notificationDatasourceProvider).markAsRead(ids: ids);
    await _loadNotifications();
  }

  Future<void> markAllAsRead() async {
    await ref.read(notificationDatasourceProvider).markAllAsRead();
    state = [];
  }
}

@Riverpod(keepAlive: true)
bool hasNewVideoFromSubscription(Ref ref) {
  return ref
      .watch(myNotificationsProvider)
      .any(
        (notification) =>
            (notification.type ==
                UserNotificationType.newVideoFromSubscription ||
            notification.type == UserNotificationType.newLiveFromSubscription),
      );
}

@Riverpod(keepAlive: true)
List<UserNotification> notificationFromVideoSubscription(
  Ref ref,
  int videoId,
) => ref
    .watch(myNotificationsProvider)
    .where(
      (notification) =>
          notification.video?.id == videoId &&
          (notification.type == UserNotificationType.newVideoFromSubscription ||
              notification.type ==
                  UserNotificationType.newLiveFromSubscription),
    )
    .toList();

@Riverpod(keepAlive: true)
List<UserNotification> notificationFromVideoChannelSubscription(
  Ref ref,
  int channelId,
) => ref
    .watch(myNotificationsProvider)
    .where(
      (notification) =>
          notification.video?.channel.id == channelId &&
          (notification.type == UserNotificationType.newVideoFromSubscription ||
              notification.type ==
                  UserNotificationType.newLiveFromSubscription),
    )
    .toList();
