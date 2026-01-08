// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoDatasource)
const videoDatasourceProvider = VideoDatasourceProvider._();

final class VideoDatasourceProvider
    extends
        $FunctionalProvider<VideoDatasource, VideoDatasource, VideoDatasource>
    with $Provider<VideoDatasource> {
  const VideoDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoDatasourceHash();

  @$internal
  @override
  $ProviderElement<VideoDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VideoDatasource create(Ref ref) {
    return videoDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoDatasource>(value),
    );
  }
}

String _$videoDatasourceHash() => r'6b6ac60316dd6c53706ef35f733d8905a19768e4';

@ProviderFor(videoService)
const videoServiceProvider = VideoServiceProvider._();

final class VideoServiceProvider
    extends $FunctionalProvider<VideoService, VideoService, VideoService>
    with $Provider<VideoService> {
  const VideoServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoServiceHash();

  @$internal
  @override
  $ProviderElement<VideoService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VideoService create(Ref ref) {
    return videoService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoService>(value),
    );
  }
}

String _$videoServiceHash() => r'9ad112dd58395af0e5bd9e9617c4ff1a436c2308';

@ProviderFor(SelectedVideo)
const selectedVideoProvider = SelectedVideoProvider._();

final class SelectedVideoProvider
    extends $NotifierProvider<SelectedVideo, Video?> {
  const SelectedVideoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedVideoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedVideoHash();

  @$internal
  @override
  SelectedVideo create() => SelectedVideo();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Video? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Video?>(value),
    );
  }
}

String _$selectedVideoHash() => r'7e90a2edf9771916429a8d9f39518376ef56ec8f';

abstract class _$SelectedVideo extends $Notifier<Video?> {
  Video? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Video?, Video?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Video?, Video?>,
              Video?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SelectedVideoDetails)
const selectedVideoDetailsProvider = SelectedVideoDetailsProvider._();

final class SelectedVideoDetailsProvider
    extends $NotifierProvider<SelectedVideoDetails, VideoDetails?> {
  const SelectedVideoDetailsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedVideoDetailsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedVideoDetailsHash();

  @$internal
  @override
  SelectedVideoDetails create() => SelectedVideoDetails();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoDetails? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoDetails?>(value),
    );
  }
}

String _$selectedVideoDetailsHash() =>
    r'73627d07827dc73fdb75875547240010d85939c3';

abstract class _$SelectedVideoDetails extends $Notifier<VideoDetails?> {
  VideoDetails? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<VideoDetails?, VideoDetails?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VideoDetails?, VideoDetails?>,
              VideoDetails?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
