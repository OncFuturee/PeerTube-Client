import 'dart:async';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/notification/notification_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

enum NotificationEvent { newNotification, read, readAll }

enum LiveVideoEventType { viewsChange, stateChange }

class LiveVideoEventPayload {
  final int videoId;
  final String state;

  LiveVideoEventPayload({required this.videoId, required this.state});

  factory LiveVideoEventPayload.fromJson(Map<String, dynamic> json) {
    return LiveVideoEventPayload(
      videoId: json['videoId'],
      state: json['state'],
    );
  }
}

class PeerTubeSocket {
  final AuthService authService;
  final ConnectedAccountSQL account;

  io.Socket? _notificationSocket;
  io.Socket? _liveVideosSocket;

  final _notificationController =
      StreamController<
        MapEntry<NotificationEvent, UserNotification?>
      >.broadcast();
  final _liveVideosController =
      StreamController<
        MapEntry<LiveVideoEventType, LiveVideoEventPayload>
      >.broadcast();

  PeerTubeSocket({required this.account, required this.authService});

  Stream<MapEntry<NotificationEvent, UserNotification?>>
  get notificationsStream => _notificationController.stream;

  Stream<MapEntry<LiveVideoEventType, LiveVideoEventPayload>>
  get liveVideosStream => _liveVideosController.stream;

  Future<void> _initNotificationSocket() async {
    if (_notificationSocket != null) return;

    if (account.isLocal) return;

    final token = await authService.getAccessToken(account);

    if (token == null) return;

    _notificationSocket = io.io(
      buildUri(account.host, '/user-notifications').toString(),
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'accessToken': token.accessToken})
          .disableAutoConnect()
          .enableReconnection()
          .build(),
    );

    _notificationSocket!.on(
      'connect',
      (_) => log.debug('Connected to notifications socket'),
    );

    _notificationSocket!.on('new-notification', (data) {
      final notification = UserNotification.fromJson(data);
      _notificationController.add(
        MapEntry(NotificationEvent.newNotification, notification),
      );
    });

    _notificationSocket!.connect();
  }

  Future<Stream<MapEntry<NotificationEvent, UserNotification?>>>
  getMyNotificationsSocket() async {
    await _initNotificationSocket();
    return notificationsStream;
  }

  void dispatchNotificationEvent(
    NotificationEvent type,
    UserNotification? notification,
  ) {
    _notificationController.add(MapEntry(type, notification));
  }

  Future<void> _initLiveVideosSocket() async {
    if (_liveVideosSocket != null) return;

    _liveVideosSocket = io.io(
      account.getApiBaseUrl('/live-videos'),
      <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
      },
    );

    _liveVideosSocket!.on(
      'connect',
      (_) => log.debug('Connected to live videos socket'),
    );

    final types = [
      LiveVideoEventType.viewsChange,
      LiveVideoEventType.stateChange,
    ];

    for (var type in types) {
      _liveVideosSocket!.on(type.name, (data) {
        final payload = LiveVideoEventPayload.fromJson(data);
        _liveVideosController.add(MapEntry(type, payload));
      });
    }

    _liveVideosSocket!.connect();
  }

  Future<void> subscribeToLiveVideosSocket(int videoId) async {
    await _initLiveVideosSocket();
    _liveVideosSocket?.emit('subscribe', {'videoId': videoId});
  }

  void unsubscribeLiveVideos(int videoId) {
    _liveVideosSocket?.emit('unsubscribe', {'videoId': videoId});
  }

  void dispose() {
    _notificationSocket?.disconnect();
    _liveVideosSocket?.disconnect();
    _notificationController.close();
    _liveVideosController.close();
  }
}
