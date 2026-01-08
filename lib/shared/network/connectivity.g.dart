// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A provider that exposes a [Connectivity] instance.

@ProviderFor(connectivityPlugin)
const connectivityPluginProvider = ConnectivityPluginProvider._();

/// A provider that exposes a [Connectivity] instance.

final class ConnectivityPluginProvider
    extends $FunctionalProvider<Connectivity, Connectivity, Connectivity>
    with $Provider<Connectivity> {
  /// A provider that exposes a [Connectivity] instance.
  const ConnectivityPluginProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityPluginProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityPluginHash();

  @$internal
  @override
  $ProviderElement<Connectivity> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Connectivity create(Ref ref) {
    return connectivityPlugin(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Connectivity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Connectivity>(value),
    );
  }
}

String _$connectivityPluginHash() =>
    r'38de7c7d11a573aa467a8b92e8a16fa3d53331d9';

/// This provider is used to check the device's connectivity status, reacting to
/// changes in connectivity and app lifecycle events.
///
/// - Uses the [Connectivity] plugin to listen to connectivity changes
/// - Uses [AppLifecycleListener] to check connectivity on app resume

@ProviderFor(ConnectivityChanges)
const connectivityChangesProvider = ConnectivityChangesProvider._();

/// This provider is used to check the device's connectivity status, reacting to
/// changes in connectivity and app lifecycle events.
///
/// - Uses the [Connectivity] plugin to listen to connectivity changes
/// - Uses [AppLifecycleListener] to check connectivity on app resume
final class ConnectivityChangesProvider
    extends $AsyncNotifierProvider<ConnectivityChanges, ConnectivityStatus> {
  /// This provider is used to check the device's connectivity status, reacting to
  /// changes in connectivity and app lifecycle events.
  ///
  /// - Uses the [Connectivity] plugin to listen to connectivity changes
  /// - Uses [AppLifecycleListener] to check connectivity on app resume
  const ConnectivityChangesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityChangesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityChangesHash();

  @$internal
  @override
  ConnectivityChanges create() => ConnectivityChanges();
}

String _$connectivityChangesHash() =>
    r'e0ef2e8cdea59480eef5add1ac6ffad9c5f9c2cd';

/// This provider is used to check the device's connectivity status, reacting to
/// changes in connectivity and app lifecycle events.
///
/// - Uses the [Connectivity] plugin to listen to connectivity changes
/// - Uses [AppLifecycleListener] to check connectivity on app resume

abstract class _$ConnectivityChanges
    extends $AsyncNotifier<ConnectivityStatus> {
  FutureOr<ConnectivityStatus> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<ConnectivityStatus>, ConnectivityStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ConnectivityStatus>, ConnectivityStatus>,
              AsyncValue<ConnectivityStatus>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(IsOnline)
const isOnlineProvider = IsOnlineProvider._();

final class IsOnlineProvider extends $NotifierProvider<IsOnline, bool> {
  const IsOnlineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isOnlineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isOnlineHash();

  @$internal
  @override
  IsOnline create() => IsOnline();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isOnlineHash() => r'469e40ef174b579bd2df0900ac7dc6fa4a82ca35';

abstract class _$IsOnline extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
