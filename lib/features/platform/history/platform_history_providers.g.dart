// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_history_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlatformHistory)
const platformHistoryProvider = PlatformHistoryProvider._();

final class PlatformHistoryProvider
    extends
        $AsyncNotifierProvider<
          PlatformHistory,
          List<PlatformHistoryElementSQL>
        > {
  const PlatformHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformHistoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformHistoryHash();

  @$internal
  @override
  PlatformHistory create() => PlatformHistory();
}

String _$platformHistoryHash() => r'a096a4e91ff5b58175d5b98bbffebf2fbd953a2e';

abstract class _$PlatformHistory
    extends $AsyncNotifier<List<PlatformHistoryElementSQL>> {
  FutureOr<List<PlatformHistoryElementSQL>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<PlatformHistoryElementSQL>>,
              List<PlatformHistoryElementSQL>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<PlatformHistoryElementSQL>>,
                List<PlatformHistoryElementSQL>
              >,
              AsyncValue<List<PlatformHistoryElementSQL>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(platformHistoryService)
const platformHistoryServiceProvider = PlatformHistoryServiceProvider._();

final class PlatformHistoryServiceProvider
    extends
        $FunctionalProvider<
          PlatformHistoryService,
          PlatformHistoryService,
          PlatformHistoryService
        >
    with $Provider<PlatformHistoryService> {
  const PlatformHistoryServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformHistoryServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformHistoryServiceHash();

  @$internal
  @override
  $ProviderElement<PlatformHistoryService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PlatformHistoryService create(Ref ref) {
    return platformHistoryService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlatformHistoryService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlatformHistoryService>(value),
    );
  }
}

String _$platformHistoryServiceHash() =>
    r'd9de1c0fddbeba7dd3573493b29719d878e99da4';

@ProviderFor(ShowDialogRemovePlatform)
const showDialogRemovePlatformProvider = ShowDialogRemovePlatformProvider._();

final class ShowDialogRemovePlatformProvider
    extends $NotifierProvider<ShowDialogRemovePlatform, bool> {
  const ShowDialogRemovePlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'showDialogRemovePlatformProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$showDialogRemovePlatformHash();

  @$internal
  @override
  ShowDialogRemovePlatform create() => ShowDialogRemovePlatform();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$showDialogRemovePlatformHash() =>
    r'8bc84b5b26dd0a78347de19d25e0f19ce2b6e499';

abstract class _$ShowDialogRemovePlatform extends $Notifier<bool> {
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
