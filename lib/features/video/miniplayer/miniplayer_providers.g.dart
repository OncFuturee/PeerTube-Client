// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'miniplayer_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IsMiniPlayerVisible)
const isMiniPlayerVisibleProvider = IsMiniPlayerVisibleProvider._();

final class IsMiniPlayerVisibleProvider
    extends $NotifierProvider<IsMiniPlayerVisible, MiniPlayerState> {
  const IsMiniPlayerVisibleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isMiniPlayerVisibleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isMiniPlayerVisibleHash();

  @$internal
  @override
  IsMiniPlayerVisible create() => IsMiniPlayerVisible();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MiniPlayerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MiniPlayerState>(value),
    );
  }
}

String _$isMiniPlayerVisibleHash() =>
    r'6b70a6e5382a69adfe648b4261a6d6ba7f28d7b6';

abstract class _$IsMiniPlayerVisible extends $Notifier<MiniPlayerState> {
  MiniPlayerState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<MiniPlayerState, MiniPlayerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MiniPlayerState, MiniPlayerState>,
              MiniPlayerState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
