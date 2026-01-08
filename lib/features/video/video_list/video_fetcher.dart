import 'package:peertube/features/video/video_model.dart';

typedef FetchVideos = Future<List<Video>> Function(int pageKey, int pageSize);

class VideoFetcher {
  static int _idCounter = 0;

  final int id;
  final FetchVideos fetch;

  VideoFetcher({required this.fetch}) : id = _idCounter++;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VideoFetcher) return false;
    return id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
