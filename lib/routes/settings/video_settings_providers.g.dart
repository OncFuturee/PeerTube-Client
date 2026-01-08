// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocalAutoPlayVideo)
const localAutoPlayVideoProvider = LocalAutoPlayVideoProvider._();

final class LocalAutoPlayVideoProvider
    extends $NotifierProvider<LocalAutoPlayVideo, bool> {
  const LocalAutoPlayVideoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localAutoPlayVideoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localAutoPlayVideoHash();

  @$internal
  @override
  LocalAutoPlayVideo create() => LocalAutoPlayVideo();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$localAutoPlayVideoHash() =>
    r'd26b3697e791905a3ea8d471d1f37bab7f054a9e';

abstract class _$LocalAutoPlayVideo extends $Notifier<bool> {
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

@ProviderFor(UserAutoPlayVideo)
const userAutoPlayVideoProvider = UserAutoPlayVideoProvider._();

final class UserAutoPlayVideoProvider
    extends $NotifierProvider<UserAutoPlayVideo, bool> {
  const UserAutoPlayVideoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userAutoPlayVideoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userAutoPlayVideoHash();

  @$internal
  @override
  UserAutoPlayVideo create() => UserAutoPlayVideo();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$userAutoPlayVideoHash() => r'ad7372f20a464519702b02452eb1ee7607e74d97';

abstract class _$UserAutoPlayVideo extends $Notifier<bool> {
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
