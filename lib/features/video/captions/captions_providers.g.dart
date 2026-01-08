// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captions_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoCaptionsDatasource)
const videoCaptionsDatasourceProvider = VideoCaptionsDatasourceProvider._();

final class VideoCaptionsDatasourceProvider
    extends
        $FunctionalProvider<
          VideoCaptionsDatasource,
          VideoCaptionsDatasource,
          VideoCaptionsDatasource
        >
    with $Provider<VideoCaptionsDatasource> {
  const VideoCaptionsDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoCaptionsDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoCaptionsDatasourceHash();

  @$internal
  @override
  $ProviderElement<VideoCaptionsDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoCaptionsDatasource create(Ref ref) {
    return videoCaptionsDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoCaptionsDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoCaptionsDatasource>(value),
    );
  }
}

String _$videoCaptionsDatasourceHash() =>
    r'82195f0679549ac232b2e605969d8e35454a0581';

@ProviderFor(CurrentCaptionsList)
const currentCaptionsListProvider = CurrentCaptionsListProvider._();

final class CurrentCaptionsListProvider
    extends $NotifierProvider<CurrentCaptionsList, List<Captions>> {
  const CurrentCaptionsListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentCaptionsListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentCaptionsListHash();

  @$internal
  @override
  CurrentCaptionsList create() => CurrentCaptionsList();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Captions> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Captions>>(value),
    );
  }
}

String _$currentCaptionsListHash() =>
    r'f0df61e99946e35a40a1d6f24a698bf77c56859b';

abstract class _$CurrentCaptionsList extends $Notifier<List<Captions>> {
  List<Captions> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Captions>, List<Captions>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Captions>, List<Captions>>,
              List<Captions>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CurrentCaptions)
const currentCaptionsProvider = CurrentCaptionsProvider._();

final class CurrentCaptionsProvider
    extends $NotifierProvider<CurrentCaptions, Captions?> {
  const CurrentCaptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentCaptionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentCaptionsHash();

  @$internal
  @override
  CurrentCaptions create() => CurrentCaptions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Captions? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Captions?>(value),
    );
  }
}

String _$currentCaptionsHash() => r'eb3045f31a584b2910636ce322c009584c95808f';

abstract class _$CurrentCaptions extends $Notifier<Captions?> {
  Captions? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Captions?, Captions?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Captions?, Captions?>,
              Captions?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
