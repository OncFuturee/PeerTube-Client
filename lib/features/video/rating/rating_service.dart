import 'package:peertube/features/video/rating/rating_datasource.dart';
import 'package:peertube/features/video/rating/rating_enum.dart';

class RatingService {
  final RatingDatasource rating;

  RatingService({required this.rating});

  Future<Rating?> getRate(String videoId) async => rating.getRate(videoId);

  List<int> updateRate({
    required String videoUuid,
    required Rating? lastRating,
    required Rating newRating,
    required int likeCount,
    required int dislikeCount,
  }) {
    try {
      if (lastRating == newRating) {
        rating.rateVideo(videoUuid, null);
        if (newRating == Rating.like) {
          likeCount--;
        } else if (newRating == Rating.dislike) {
          dislikeCount--;
        }
      } else {
        rating.rateVideo(videoUuid, newRating);
        if (lastRating == Rating.like) {
          likeCount--;
        } else if (lastRating == Rating.dislike) {
          dislikeCount--;
        }
        if (newRating == Rating.like) {
          likeCount++;
        } else if (newRating == Rating.dislike) {
          dislikeCount++;
        }
      }
      return [likeCount, dislikeCount];
    } catch (e) {
      throw Exception('An error has occurred : $e');
    }
  }
}
