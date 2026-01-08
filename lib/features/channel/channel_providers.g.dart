// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoChannelDatasource)
const videoChannelDatasourceProvider = VideoChannelDatasourceProvider._();

final class VideoChannelDatasourceProvider
    extends
        $FunctionalProvider<
          VideoChannelDatasource,
          VideoChannelDatasource,
          VideoChannelDatasource
        >
    with $Provider<VideoChannelDatasource> {
  const VideoChannelDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoChannelDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoChannelDatasourceHash();

  @$internal
  @override
  $ProviderElement<VideoChannelDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoChannelDatasource create(Ref ref) {
    return videoChannelDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoChannelDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoChannelDatasource>(value),
    );
  }
}

String _$videoChannelDatasourceHash() =>
    r'fa3a1105eb448fff8e4fd80803fc4d29d236d656';

@ProviderFor(videoChannelService)
const videoChannelServiceProvider = VideoChannelServiceProvider._();

final class VideoChannelServiceProvider
    extends
        $FunctionalProvider<
          VideoChannelService,
          VideoChannelService,
          VideoChannelService
        >
    with $Provider<VideoChannelService> {
  const VideoChannelServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoChannelServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoChannelServiceHash();

  @$internal
  @override
  $ProviderElement<VideoChannelService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoChannelService create(Ref ref) {
    return videoChannelService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoChannelService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoChannelService>(value),
    );
  }
}

String _$videoChannelServiceHash() =>
    r'3182264790f9d936c17f75127c70398cd525fd9c';

@ProviderFor(videoChannelDetails)
const videoChannelDetailsProvider = VideoChannelDetailsFamily._();

final class VideoChannelDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<VideoChannelDetails>,
          VideoChannelDetails,
          FutureOr<VideoChannelDetails>
        >
    with
        $FutureModifier<VideoChannelDetails>,
        $FutureProvider<VideoChannelDetails> {
  const VideoChannelDetailsProvider._({
    required VideoChannelDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'videoChannelDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$videoChannelDetailsHash();

  @override
  String toString() {
    return r'videoChannelDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<VideoChannelDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<VideoChannelDetails> create(Ref ref) {
    final argument = this.argument as String;
    return videoChannelDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VideoChannelDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$videoChannelDetailsHash() =>
    r'2326ca1f95a32384010ddc9e702faad43700e1cc';

final class VideoChannelDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<VideoChannelDetails>, String> {
  const VideoChannelDetailsFamily._()
    : super(
        retry: null,
        name: r'videoChannelDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VideoChannelDetailsProvider call(String channelHandle) =>
      VideoChannelDetailsProvider._(argument: channelHandle, from: this);

  @override
  String toString() => r'videoChannelDetailsProvider';
}
