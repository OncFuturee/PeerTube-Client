import 'package:peertube/features/video/playlist/playlist_model.dart';

class PlaylistState {
  final List<VideoPlaylistElement> queue;
  final int currentIndex;
  final Playlist? playlist;

  PlaylistState({
    required this.queue,
    required this.currentIndex,
    this.playlist,
  });

  PlaylistState copyWith({
    List<VideoPlaylistElement>? queue,
    int? currentIndex,
  }) {
    return PlaylistState(
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
      playlist: playlist,
    );
  }

  VideoPlaylistElement? get currentVideo =>
      queue.isNotEmpty ? queue[currentIndex] : null;

  bool get hasNext => currentIndex < queue.length - 1;
  bool get hasPrevious => currentIndex > 0;
}
