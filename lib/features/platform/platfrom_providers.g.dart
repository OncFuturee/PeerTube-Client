// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platfrom_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ShowDialogGoPlatform)
const showDialogGoPlatformProvider = ShowDialogGoPlatformProvider._();

final class ShowDialogGoPlatformProvider
    extends $NotifierProvider<ShowDialogGoPlatform, bool> {
  const ShowDialogGoPlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'showDialogGoPlatformProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$showDialogGoPlatformHash();

  @$internal
  @override
  ShowDialogGoPlatform create() => ShowDialogGoPlatform();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$showDialogGoPlatformHash() =>
    r'0b62174602cb78be68a47dcada522f0714d4e189';

abstract class _$ShowDialogGoPlatform extends $Notifier<bool> {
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
