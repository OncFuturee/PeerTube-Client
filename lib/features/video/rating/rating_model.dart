import 'package:peertube/features/video/rating/rating_enum.dart';

class VideoRating {
  final int likes;
  final int dislikes;
  final Rating? rating;

  const VideoRating({required this.likes, required this.dislikes, this.rating});

  VideoRating copyWith({int? likes, int? dislikes, Rating? rating}) {
    return VideoRating(
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      rating: rating,
    );
  }
}
