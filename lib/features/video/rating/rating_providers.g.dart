// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ratingDatasource)
const ratingDatasourceProvider = RatingDatasourceProvider._();

final class RatingDatasourceProvider
    extends
        $FunctionalProvider<
          RatingDatasource,
          RatingDatasource,
          RatingDatasource
        >
    with $Provider<RatingDatasource> {
  const RatingDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingDatasourceHash();

  @$internal
  @override
  $ProviderElement<RatingDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RatingDatasource create(Ref ref) {
    return ratingDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RatingDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RatingDatasource>(value),
    );
  }
}

String _$ratingDatasourceHash() => r'3916b0a126ea2cf165b81ebe993878302d990f53';

@ProviderFor(ratingService)
const ratingServiceProvider = RatingServiceProvider._();

final class RatingServiceProvider
    extends $FunctionalProvider<RatingService, RatingService, RatingService>
    with $Provider<RatingService> {
  const RatingServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingServiceHash();

  @$internal
  @override
  $ProviderElement<RatingService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RatingService create(Ref ref) {
    return ratingService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RatingService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RatingService>(value),
    );
  }
}

String _$ratingServiceHash() => r'12a62a4d059ab875c686f2ceb9d1c505bfdb489e';

@ProviderFor(CurrentVideoRating)
const currentVideoRatingProvider = CurrentVideoRatingProvider._();

final class CurrentVideoRatingProvider
    extends $AsyncNotifierProvider<CurrentVideoRating, VideoRating> {
  const CurrentVideoRatingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentVideoRatingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentVideoRatingHash();

  @$internal
  @override
  CurrentVideoRating create() => CurrentVideoRating();
}

String _$currentVideoRatingHash() =>
    r'bd7f29649a6bdc67c017f9b0a2b9c9bdc40fcb08';

abstract class _$CurrentVideoRating extends $AsyncNotifier<VideoRating> {
  FutureOr<VideoRating> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<VideoRating>, VideoRating>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VideoRating>, VideoRating>,
              AsyncValue<VideoRating>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
