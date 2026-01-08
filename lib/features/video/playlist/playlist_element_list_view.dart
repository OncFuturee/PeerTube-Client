import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:peertube/features/video/playlist/playlist_element_miniature.dart';
import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/shared/shared.dart';

enum PlaylistElementsFetchMethod { notifier, datasource }

class PlaylistElementsSliverList extends ConsumerStatefulWidget {
  final String host;

  final int pageSize;

  final Playlist playlist;

  final PlaylistElementsFetchMethod fetchMethod;

  const PlaylistElementsSliverList({
    super.key,
    required this.host,
    required this.playlist,
    this.pageSize = 20,
    this.fetchMethod = PlaylistElementsFetchMethod.datasource,
  });

  @override
  ConsumerState<PlaylistElementsSliverList> createState() =>
      _PlaylistElementsListViewState();
}

class _PlaylistElementsListViewState
    extends ConsumerState<PlaylistElementsSliverList> {
  late final _pagingController = PagingController<int, VideoPlaylistElement>(
    getNextPageKey: (state) => getNextPageKey(state, widget.pageSize),
    fetchPage: (pageKey) => _fetchPage(pageKey),
  );

  Future<List<VideoPlaylistElement>> _fetchPage(int pageKey) async {
    List<VideoPlaylistElement> newItems = [];

    if (!mounted) return [];
    if (widget.fetchMethod == PlaylistElementsFetchMethod.notifier) {
      if (pageKey == 1) {
        final length = ref.read(myPlaylistStateProvider).queue.length;
        if (length != widget.pageSize) {
          await ref
              .read(myPlaylistStateProvider.notifier)
              .fetchMoreVideos(widget.pageSize - length);
        }
        if (!mounted) return [];
        newItems = ref.read(myPlaylistStateProvider).queue;
      } else {
        newItems = (await ref
            .read(myPlaylistStateProvider.notifier)
            .fetchMoreVideos(widget.pageSize))!;
      }
    } else if (widget.fetchMethod == PlaylistElementsFetchMethod.datasource) {
      newItems = await ref
          .read(playlistDatasourceProvider)
          .fetchPlaylistVideos(
            widget.playlist.uuid,
            start: (pageKey - 1) * widget.pageSize,
            count: widget.pageSize,
          );
    }
    return newItems;
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedSliverList<int, VideoPlaylistElement>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<VideoPlaylistElement>(
            itemBuilder: (context, videoPlaylistElement, index) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: PlaylistElementMiniature(
                videoPlaylistElement: videoPlaylistElement,
                host: widget.host,
                active:
                    widget.fetchMethod ==
                        PlaylistElementsFetchMethod.notifier &&
                    ref.watch(myPlaylistStateProvider).currentIndex == index,
                onTap: () {
                  final playlistState = ref.read(myPlaylistStateProvider);
                  var itemList = _pagingController.items;

                  if (widget.fetchMethod ==
                          PlaylistElementsFetchMethod.datasource ||
                      playlistState.playlist?.id != widget.playlist.id) {
                    ref
                        .read(myPlaylistStateProvider.notifier)
                        .setPlaylist(
                          itemList ?? [],
                          widget.playlist,
                          startIndex: videoPlaylistElement.position - 1,
                        );
                    String queryParams = '';
                    if (videoPlaylistElement.startTimestamp != null &&
                        videoPlaylistElement.stopTimestamp != null) {
                      queryParams =
                          '?start=${videoPlaylistElement.startTimestamp}&end=${videoPlaylistElement.stopTimestamp}';
                    } else if (videoPlaylistElement.startTimestamp != null) {
                      queryParams =
                          '?start=${videoPlaylistElement.startTimestamp}';
                    } else if (videoPlaylistElement.stopTimestamp != null) {
                      queryParams =
                          '?start=${videoPlaylistElement.stopTimestamp}';
                    }
                    GoRouter.of(context).push(
                      '/video/${videoPlaylistElement.video.uuid}$queryParams',
                    );
                  } else if (playlistState.currentIndex == index) {
                    return;
                  } else {
                    ref.read(myPlaylistStateProvider.notifier).goTo(index);
                    ref
                        .read(selectedVideoDetailsProvider.notifier)
                        .loadSelectedVideo(
                          videoUuid: videoPlaylistElement.video.uuid,
                          startTime: videoPlaylistElement.startTimestamp,
                          endTime: videoPlaylistElement.stopTimestamp,
                        );
                  }
                },
              ),
            ),
            noItemsFoundIndicatorBuilder: (context) =>
                Center(child: Text(t(context)!.noResult)),
          ),
        );
      },
    );
  }
}
