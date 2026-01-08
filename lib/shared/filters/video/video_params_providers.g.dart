// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_params_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VideoFilter)
const videoFilterProvider = VideoFilterFamily._();

final class VideoFilterProvider
    extends $AsyncNotifierProvider<VideoFilter, VideoParams> {
  const VideoFilterProvider._({
    required VideoFilterFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'videoFilterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$videoFilterHash();

  @override
  String toString() {
    return r'videoFilterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VideoFilter create() => VideoFilter();

  @override
  bool operator ==(Object other) {
    return other is VideoFilterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$videoFilterHash() => r'd929819deadd3b5a4ce8e2cb84d28ecefe034614';

final class VideoFilterFamily extends $Family
    with
        $ClassFamilyOverride<
          VideoFilter,
          AsyncValue<VideoParams>,
          VideoParams,
          FutureOr<VideoParams>,
          String
        > {
  const VideoFilterFamily._()
    : super(
        retry: null,
        name: r'videoFilterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VideoFilterProvider call({required String screen}) =>
      VideoFilterProvider._(argument: screen, from: this);

  @override
  String toString() => r'videoFilterProvider';
}

abstract class _$VideoFilter extends $AsyncNotifier<VideoParams> {
  late final _$args = ref.$arg as String;
  String get screen => _$args;

  FutureOr<VideoParams> build({required String screen});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(screen: _$args);
    final ref = this.ref as $Ref<AsyncValue<VideoParams>, VideoParams>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VideoParams>, VideoParams>,
              AsyncValue<VideoParams>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
