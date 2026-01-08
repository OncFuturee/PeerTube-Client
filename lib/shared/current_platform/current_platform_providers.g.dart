// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_platform_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentPlatform)
const currentPlatformProvider = CurrentPlatformProvider._();

final class CurrentPlatformProvider
    extends $NotifierProvider<CurrentPlatform, CurrentPlatformModel?> {
  const CurrentPlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPlatformProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPlatformHash();

  @$internal
  @override
  CurrentPlatform create() => CurrentPlatform();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CurrentPlatformModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CurrentPlatformModel?>(value),
    );
  }
}

String _$currentPlatformHash() => r'85420d581474af64f17003b60a7559349c6a3d9b';

abstract class _$CurrentPlatform extends $Notifier<CurrentPlatformModel?> {
  CurrentPlatformModel? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<CurrentPlatformModel?, CurrentPlatformModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CurrentPlatformModel?, CurrentPlatformModel?>,
              CurrentPlatformModel?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(currentPlatformNonNullable)
const currentPlatformNonNullableProvider =
    CurrentPlatformNonNullableProvider._();

final class CurrentPlatformNonNullableProvider
    extends $FunctionalProvider<dynamic, dynamic, dynamic>
    with $Provider<dynamic> {
  const CurrentPlatformNonNullableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPlatformNonNullableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPlatformNonNullableHash();

  @$internal
  @override
  $ProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  dynamic create(Ref ref) {
    return currentPlatformNonNullable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(dynamic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<dynamic>(value),
    );
  }
}

String _$currentPlatformNonNullableHash() =>
    r'6138a9418ff83369acc03f9663ddaab33b82b18a';
