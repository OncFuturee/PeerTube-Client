// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationDatasource)
const notificationDatasourceProvider = NotificationDatasourceProvider._();

final class NotificationDatasourceProvider
    extends
        $FunctionalProvider<
          NotificationDatasource,
          NotificationDatasource,
          NotificationDatasource
        >
    with $Provider<NotificationDatasource> {
  const NotificationDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationDatasourceHash();

  @$internal
  @override
  $ProviderElement<NotificationDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationDatasource create(Ref ref) {
    return notificationDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationDatasource>(value),
    );
  }
}

String _$notificationDatasourceHash() =>
    r'1088a0c83d3a9cb7dee96e7bcd693527129a5986';

@ProviderFor(notificationsStream)
const notificationsStreamProvider = NotificationsStreamProvider._();

final class NotificationsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<MapEntry<NotificationEvent, UserNotification?>>,
          MapEntry<NotificationEvent, UserNotification?>,
          Stream<MapEntry<NotificationEvent, UserNotification?>>
        >
    with
        $FutureModifier<MapEntry<NotificationEvent, UserNotification?>>,
        $StreamProvider<MapEntry<NotificationEvent, UserNotification?>> {
  const NotificationsStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsStreamHash();

  @$internal
  @override
  $StreamProviderElement<MapEntry<NotificationEvent, UserNotification?>>
  $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<MapEntry<NotificationEvent, UserNotification?>> create(Ref ref) {
    return notificationsStream(ref);
  }
}

String _$notificationsStreamHash() =>
    r'8ba84f616c8a0c5aaa282f1c18cd73033eaf4be7';

@ProviderFor(MyNotifications)
const myNotificationsProvider = MyNotificationsProvider._();

final class MyNotificationsProvider
    extends $NotifierProvider<MyNotifications, List<UserNotification>> {
  const MyNotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myNotificationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myNotificationsHash();

  @$internal
  @override
  MyNotifications create() => MyNotifications();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserNotification> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserNotification>>(value),
    );
  }
}

String _$myNotificationsHash() => r'2d7c8bc5bfc48619d120cb4454acded46fa1572a';

abstract class _$MyNotifications extends $Notifier<List<UserNotification>> {
  List<UserNotification> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<List<UserNotification>, List<UserNotification>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<UserNotification>, List<UserNotification>>,
              List<UserNotification>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(hasNewVideoFromSubscription)
const hasNewVideoFromSubscriptionProvider =
    HasNewVideoFromSubscriptionProvider._();

final class HasNewVideoFromSubscriptionProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  const HasNewVideoFromSubscriptionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasNewVideoFromSubscriptionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasNewVideoFromSubscriptionHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return hasNewVideoFromSubscription(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$hasNewVideoFromSubscriptionHash() =>
    r'2e7dec8028f54fb878a8d293b326777f11b64f96';

@ProviderFor(notificationFromVideoSubscription)
const notificationFromVideoSubscriptionProvider =
    NotificationFromVideoSubscriptionFamily._();

final class NotificationFromVideoSubscriptionProvider
    extends
        $FunctionalProvider<
          List<UserNotification>,
          List<UserNotification>,
          List<UserNotification>
        >
    with $Provider<List<UserNotification>> {
  const NotificationFromVideoSubscriptionProvider._({
    required NotificationFromVideoSubscriptionFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'notificationFromVideoSubscriptionProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$notificationFromVideoSubscriptionHash();

  @override
  String toString() {
    return r'notificationFromVideoSubscriptionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<UserNotification>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<UserNotification> create(Ref ref) {
    final argument = this.argument as int;
    return notificationFromVideoSubscription(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserNotification> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserNotification>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NotificationFromVideoSubscriptionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$notificationFromVideoSubscriptionHash() =>
    r'e71032a588be17ebc8a9cb12bc3b6e4304bb8811';

final class NotificationFromVideoSubscriptionFamily extends $Family
    with $FunctionalFamilyOverride<List<UserNotification>, int> {
  const NotificationFromVideoSubscriptionFamily._()
    : super(
        retry: null,
        name: r'notificationFromVideoSubscriptionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  NotificationFromVideoSubscriptionProvider call(int videoId) =>
      NotificationFromVideoSubscriptionProvider._(
        argument: videoId,
        from: this,
      );

  @override
  String toString() => r'notificationFromVideoSubscriptionProvider';
}

@ProviderFor(notificationFromVideoChannelSubscription)
const notificationFromVideoChannelSubscriptionProvider =
    NotificationFromVideoChannelSubscriptionFamily._();

final class NotificationFromVideoChannelSubscriptionProvider
    extends
        $FunctionalProvider<
          List<UserNotification>,
          List<UserNotification>,
          List<UserNotification>
        >
    with $Provider<List<UserNotification>> {
  const NotificationFromVideoChannelSubscriptionProvider._({
    required NotificationFromVideoChannelSubscriptionFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'notificationFromVideoChannelSubscriptionProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$notificationFromVideoChannelSubscriptionHash();

  @override
  String toString() {
    return r'notificationFromVideoChannelSubscriptionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<UserNotification>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<UserNotification> create(Ref ref) {
    final argument = this.argument as int;
    return notificationFromVideoChannelSubscription(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserNotification> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserNotification>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NotificationFromVideoChannelSubscriptionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$notificationFromVideoChannelSubscriptionHash() =>
    r'93fc26f187f87e035559668363dcbb91e58159ee';

final class NotificationFromVideoChannelSubscriptionFamily extends $Family
    with $FunctionalFamilyOverride<List<UserNotification>, int> {
  const NotificationFromVideoChannelSubscriptionFamily._()
    : super(
        retry: null,
        name: r'notificationFromVideoChannelSubscriptionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  NotificationFromVideoChannelSubscriptionProvider call(int channelId) =>
      NotificationFromVideoChannelSubscriptionProvider._(
        argument: channelId,
        from: this,
      );

  @override
  String toString() => r'notificationFromVideoChannelSubscriptionProvider';
}
