// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orientation.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentOrientation)
const currentOrientationProvider = CurrentOrientationProvider._();

final class CurrentOrientationProvider
    extends $NotifierProvider<CurrentOrientation, Orientation> {
  const CurrentOrientationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentOrientationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentOrientationHash();

  @$internal
  @override
  CurrentOrientation create() => CurrentOrientation();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Orientation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Orientation>(value),
    );
  }
}

String _$currentOrientationHash() =>
    r'd4ec92301634adb37e0f80b99361679c8eef88f8';

abstract class _$CurrentOrientation extends $Notifier<Orientation> {
  Orientation build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Orientation, Orientation>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Orientation, Orientation>,
              Orientation,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CurrentNativeOrientation)
const currentNativeOrientationProvider = CurrentNativeOrientationProvider._();

final class CurrentNativeOrientationProvider
    extends
        $NotifierProvider<CurrentNativeOrientation, NativeDeviceOrientation> {
  const CurrentNativeOrientationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentNativeOrientationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentNativeOrientationHash();

  @$internal
  @override
  CurrentNativeOrientation create() => CurrentNativeOrientation();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NativeDeviceOrientation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NativeDeviceOrientation>(value),
    );
  }
}

String _$currentNativeOrientationHash() =>
    r'f5397c6eee43dc96a1f48a30364e7852358871ec';

abstract class _$CurrentNativeOrientation
    extends $Notifier<NativeDeviceOrientation> {
  NativeDeviceOrientation build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<NativeDeviceOrientation, NativeDeviceOrientation>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NativeDeviceOrientation, NativeDeviceOrientation>,
              NativeDeviceOrientation,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
