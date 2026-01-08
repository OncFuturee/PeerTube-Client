import 'package:peertube/features/video/playlist/playlist_datasource.dart';
import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/features/video/playlist/playlist_state.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'playlist_providers.g.dart';

@Riverpod(keepAlive: true)
class MyPlaylistState extends _$MyPlaylistState {
  @override
  PlaylistState build() => PlaylistState(queue: [], currentIndex: 0);

  void setPlaylist(
    List<VideoPlaylistElement> elements,
    Playlist? playlist, {
    int startIndex = 0,
  }) {
    if (elements.isNotEmpty &&
        startIndex >= 0 &&
        startIndex < elements.length) {
      state = PlaylistState(
        queue: elements,
        playlist: playlist,
        currentIndex: startIndex,
      );
    }
  }

  void addToPlaylist(List<VideoPlaylistElement> newItems) {
    if (newItems.isNotEmpty) {
      state = state.copyWith(queue: [...state.queue, ...newItems]);
    }
  }

  Future<List<VideoPlaylistElement>?> fetchMoreVideos(int count) async {
    if (state.playlist == null) return null;
    final newVideos = await ref
        .read(playlistDatasourceProvider)
        .fetchPlaylistVideos(
          state.playlist!.uuid,
          start: state.queue.length,
          count: count,
        );

    addToPlaylist(newVideos);
    return newVideos;
  }

  VideoPlaylistElement getCurrent() => state.queue[state.currentIndex];

  void next() {
    if (state.currentIndex < state.queue.length - 1) {
      state = state.copyWith(currentIndex: state.currentIndex + 1);
    }
  }

  void previous() {
    if (state.currentIndex > 0) {
      state = state.copyWith(currentIndex: state.currentIndex - 1);
    }
  }

  void goTo(int index) {
    if (index >= 0 && index < state.queue.length) {
      state = state.copyWith(currentIndex: index);
    }
  }
}

@Riverpod(keepAlive: true)
PlaylistDatasource playlistDatasource(Ref ref) => PlaylistDatasource(
  network: ref.watch(networkServiceProvider),
  httpService: ref.watch(httpServiceProvider),
);
