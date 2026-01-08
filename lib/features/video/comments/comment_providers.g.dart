// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoCommentDatasource)
const videoCommentDatasourceProvider = VideoCommentDatasourceProvider._();

final class VideoCommentDatasourceProvider
    extends
        $FunctionalProvider<
          VideoCommentDatasource,
          VideoCommentDatasource,
          VideoCommentDatasource
        >
    with $Provider<VideoCommentDatasource> {
  const VideoCommentDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoCommentDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoCommentDatasourceHash();

  @$internal
  @override
  $ProviderElement<VideoCommentDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoCommentDatasource create(Ref ref) {
    return videoCommentDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoCommentDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoCommentDatasource>(value),
    );
  }
}

String _$videoCommentDatasourceHash() =>
    r'2acdf85c7b7c4280ceb12f61e93ed0eaf48ceabf';

@ProviderFor(totalComments)
const totalCommentsProvider = TotalCommentsFamily._();

final class TotalCommentsProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  const TotalCommentsProvider._({
    required TotalCommentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'totalCommentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$totalCommentsHash();

  @override
  String toString() {
    return r'totalCommentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as String;
    return totalComments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TotalCommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$totalCommentsHash() => r'872955f6c48032423e1848c71199b91150d36823';

final class TotalCommentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, String> {
  const TotalCommentsFamily._()
    : super(
        retry: null,
        name: r'totalCommentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TotalCommentsProvider call(String videoUuid) =>
      TotalCommentsProvider._(argument: videoUuid, from: this);

  @override
  String toString() => r'totalCommentsProvider';
}
