import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/rating/rating_datasource.dart';
import 'package:peertube/features/video/rating/rating_enum.dart';
import 'package:peertube/features/video/rating/rating_model.dart';
import 'package:peertube/features/video/rating/rating_service.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rating_providers.g.dart';

@riverpod
RatingDatasource ratingDatasource(Ref ref) => RatingDatasource(
  asyncAccount: ref.watch(currentConnectedAccountProvider.future),
  httpService: ref.watch(httpServiceProvider),
);

@riverpod
RatingService ratingService(Ref ref) =>
    RatingService(rating: ref.watch(ratingDatasourceProvider));

@riverpod
class CurrentVideoRating extends _$CurrentVideoRating {
  @override
  Future<VideoRating> build() async {
    final videoDetails = ref.watch(selectedVideoDetailsProvider);

    if (videoDetails == null) {
      throw NoDataException('No video selected');
    }

    final account = await ref.read(currentConnectedAccountProvider.future);

    Rating? userRating;
    if (!account.isLocal) {
      final ratingService = ref.watch(ratingServiceProvider);
      userRating = await ratingService.getRate(videoDetails.uuid);
    }

    return VideoRating(
      likes: videoDetails.likes,
      dislikes: videoDetails.dislikes,
      rating: userRating,
    );
  }

  Future<void> updateRating(Rating newRating) async {
    final current = state.value;
    if (current == null) return;
    final videoDetails = ref.read(selectedVideoDetailsProvider);
    if (videoDetails == null) return;

    final ratingService = ref.read(ratingServiceProvider);

    final updatedCounts = ratingService.updateRate(
      videoUuid: videoDetails.uuid,
      lastRating: current.rating,
      newRating: newRating,
      likeCount: current.likes,
      dislikeCount: current.dislikes,
    );

    final newRatingValue = current.rating == newRating ? null : newRating;
    state = AsyncData(
      current.copyWith(
        likes: updatedCounts[0],
        dislikes: updatedCounts[1],
        rating: newRatingValue,
      ),
    );
  }
}
