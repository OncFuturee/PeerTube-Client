// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_player_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MyVideoPlayerController)
const myVideoPlayerControllerProvider = MyVideoPlayerControllerProvider._();

final class MyVideoPlayerControllerProvider
    extends
        $NotifierProvider<
          MyVideoPlayerController,
          Raw<VideoPlayerController?>?
        > {
  const MyVideoPlayerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myVideoPlayerControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myVideoPlayerControllerHash();

  @$internal
  @override
  MyVideoPlayerController create() => MyVideoPlayerController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<VideoPlayerController?>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<VideoPlayerController?>?>(value),
    );
  }
}

String _$myVideoPlayerControllerHash() =>
    r'c63772a0b65ac915fd2b73c0ab4da190814a741a';

abstract class _$MyVideoPlayerController
    extends $Notifier<Raw<VideoPlayerController?>?> {
  Raw<VideoPlayerController?>? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<Raw<VideoPlayerController?>?, Raw<VideoPlayerController?>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Raw<VideoPlayerController?>?,
                Raw<VideoPlayerController?>?
              >,
              Raw<VideoPlayerController?>?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(DragPosition)
const dragPositionProvider = DragPositionProvider._();

final class DragPositionProvider
    extends $NotifierProvider<DragPosition, double?> {
  const DragPositionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dragPositionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dragPositionHash();

  @$internal
  @override
  DragPosition create() => DragPosition();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double?>(value),
    );
  }
}

String _$dragPositionHash() => r'18101de70fa9d82960f0f15e77f6049fbffcf059';

abstract class _$DragPosition extends $Notifier<double?> {
  double? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<double?, double?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double?, double?>,
              double?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SelectectResolution)
const selectectResolutionProvider = SelectectResolutionProvider._();

final class SelectectResolutionProvider
    extends $NotifierProvider<SelectectResolution, VideoResolution> {
  const SelectectResolutionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectectResolutionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectectResolutionHash();

  @$internal
  @override
  SelectectResolution create() => SelectectResolution();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoResolution value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoResolution>(value),
    );
  }
}

String _$selectectResolutionHash() =>
    r'455cfb3532fec8d4a31108b6093da2d2e9f913a4';

abstract class _$SelectectResolution extends $Notifier<VideoResolution> {
  VideoResolution build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<VideoResolution, VideoResolution>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VideoResolution, VideoResolution>,
              VideoResolution,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CurrentVideoResolutions)
const currentVideoResolutionsProvider = CurrentVideoResolutionsProvider._();

final class CurrentVideoResolutionsProvider
    extends
        $NotifierProvider<CurrentVideoResolutions, Map<VideoResolution, Uri>> {
  const CurrentVideoResolutionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentVideoResolutionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentVideoResolutionsHash();

  @$internal
  @override
  CurrentVideoResolutions create() => CurrentVideoResolutions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<VideoResolution, Uri> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<VideoResolution, Uri>>(value),
    );
  }
}

String _$currentVideoResolutionsHash() =>
    r'7c90af32ddf562fbb6b9f0cc7a023003607453bb';

abstract class _$CurrentVideoResolutions
    extends $Notifier<Map<VideoResolution, Uri>> {
  Map<VideoResolution, Uri> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<Map<VideoResolution, Uri>, Map<VideoResolution, Uri>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<VideoResolution, Uri>, Map<VideoResolution, Uri>>,
              Map<VideoResolution, Uri>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(IsFullScreen)
const isFullScreenProvider = IsFullScreenProvider._();

final class IsFullScreenProvider extends $NotifierProvider<IsFullScreen, bool> {
  const IsFullScreenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isFullScreenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isFullScreenHash();

  @$internal
  @override
  IsFullScreen create() => IsFullScreen();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isFullScreenHash() => r'1d2198e4eca932a9b16d592fe384e67173d5c4af';

abstract class _$IsFullScreen extends $Notifier<bool> {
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
