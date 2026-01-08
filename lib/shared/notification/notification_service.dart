import 'package:flutter_local_notifications/flutter_local_notifications.dart';

enum NotificationChannelType {
  upload(
    'upload_channel',
    'Video Uploads',
    'Notifications for video upload progress',
  ),
  general('general_channel', 'General', 'General notifications');

  final String id;
  final String name;
  final String description;

  const NotificationChannelType(this.id, this.name, this.description);
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('ic_notification');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: false,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(settings);
    _initialized = true;

    for (final channel in NotificationChannelType.values) {
      final androidChannel = AndroidNotificationChannel(
        channel.id,
        channel.name,
        description: channel.description,
        importance: Importance.low,
        enableVibration: false,
        playSound: false,
      );

      await _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(androidChannel);
    }
  }

  Future<void> showProgress({
    required String id,
    required String title,
    required String body,
    required int progress,
    required int maxProgress,
    NotificationChannelType channel = NotificationChannelType.general,
    String? payload,
  }) async {
    await initialize();

    final notificationId = id.hashCode;
    final percentage = ((progress / maxProgress) * 100).toInt();

    final androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.low,
      priority: Priority.low,
      showProgress: true,
      maxProgress: maxProgress,
      progress: progress,
      ongoing: true,
      autoCancel: false,
      enableVibration: false,
      playSound: false,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: false,
      subtitle: '$percentage%',
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      notificationId,
      title,
      '$body - $percentage%',
      details,
      payload: payload,
    );
  }

  Future<void> show({
    required String id,
    required String title,
    required String body,
    NotificationChannelType channel = NotificationChannelType.general,
    bool autoCancel = true,
    bool playSound = true,
    String? payload,
  }) async {
    await initialize();

    final notificationId = id.hashCode;

    final androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      autoCancel: autoCancel,
      playSound: playSound,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: playSound,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      notificationId,
      title,
      body,
      details,
      payload: payload,
    );
  }

  Future<void> showSuccess({
    required String id,
    required String title,
    required String body,
    NotificationChannelType channel = NotificationChannelType.general,
    String? payload,
  }) async {
    await show(
      id: id,
      title: title,
      body: body,
      channel: channel,
      autoCancel: true,
      playSound: true,
      payload: payload,
    );
  }

  Future<void> showError({
    required String id,
    required String title,
    required String body,
    NotificationChannelType channel = NotificationChannelType.general,
    String? payload,
  }) async {
    await show(
      id: id,
      title: title,
      body: body,
      channel: channel,
      autoCancel: true,
      playSound: true,
      payload: payload,
    );
  }

  Future<void> cancel(String id) async {
    final notificationId = id.hashCode;
    await _notifications.cancel(notificationId);
  }

  Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }
}
