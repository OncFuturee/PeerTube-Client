import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/playlist/playlist_miniature.dart';
import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/shared/shared.dart';

enum PlaylistListViewSourceType { channel, account }

class PlaylistsListView extends ConsumerStatefulWidget {
  final String handle;
  final ConnectedAccountSQL account;
  final PlaylistParams params;
  final bool isHorizontal;

  final PlaylistListViewSourceType sourceType;
  const PlaylistsListView({
    super.key,
    required this.handle,
    required this.account,
    this.isHorizontal = false,
    this.params = const PlaylistParams(),
    this.sourceType = PlaylistListViewSourceType.channel,
  });

  @override
  ConsumerState<PlaylistsListView> createState() =>
      _ChannelPlaylistsListViewState();
}

class _ChannelPlaylistsListViewState extends ConsumerState<PlaylistsListView> {
  static const _pageSize = 20;

  late final _pagingController = PagingController<int, Playlist>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) async =>
        widget.sourceType == PlaylistListViewSourceType.channel
        ? await ref
              .read(playlistDatasourceProvider)
              .fetchPlaylistsFromChannel(
                widget.handle,
                commonParams: widget.params.copyWith(
                  start: (pageKey - 1) * _pageSize,
                  count: _pageSize,
                ),
              )
        : await ref
              .read(playlistDatasourceProvider)
              .fetchPlaylistsFromAccount(
                widget.handle,
                commonParams: widget.params.copyWith(
                  start: (pageKey - 1) * _pageSize,
                  count: _pageSize,
                ),
              ),
  );

  @override
  void didUpdateWidget(PlaylistsListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.params != widget.params ||
        oldWidget.handle != widget.handle) {
      _pagingController.refresh();
    }
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.isHorizontal ? PlaylistMiniature.height : null,
      child: PagingListener(
        controller: _pagingController,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, Playlist>(
            state: state,
            fetchNextPage: fetchNextPage,
            scrollDirection: widget.isHorizontal
                ? Axis.horizontal
                : Axis.vertical,
            builderDelegate: PagedChildBuilderDelegate<Playlist>(
              itemBuilder: (context, playlist, index) => widget.isHorizontal
                  ? PlaylistMiniature(
                      videoCount: playlist.videosLength,
                      onTap: () => GoRouter.of(
                        context,
                      ).push('/playlists/${playlist.uuid}'),
                      thumbnailUrl: playlist.thumbnailPath == null
                          ? null
                          : buildUri(
                              widget.account.isLocal
                                  ? ref
                                        .watch(
                                          currentPlatformNonNullableProvider,
                                        )
                                        .host
                                  : widget.account.host,
                              playlist.thumbnailPath!,
                            ).toString(),
                      name: playlist.displayName,
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        minTileHeight: PlaylistMiniature.height,
                        minVerticalPadding: 0,
                        onTap: () => GoRouter.of(
                          context,
                        ).push('/playlists/${playlist.uuid}'),
                        title: Row(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: SizedBox(
                                child: PlaylistMiniature(
                                  videoCount: playlist.videosLength,
                                  thumbnailUrl: playlist.thumbnailPath == null
                                      ? null
                                      : buildUri(
                                          widget.account.isLocal
                                              ? ref
                                                    .watch(
                                                      currentPlatformNonNullableProvider,
                                                    )
                                                    .host
                                              : widget.account.host,
                                          playlist.thumbnailPath!,
                                        ).toString(),
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              // Ajoutez Expanded ici
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    playlist.displayName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2, // Limite à 2 lignes
                                    overflow: TextOverflow
                                        .ellipsis, // Ajoute des points de suspension
                                  ),
                                  Text(
                                    timeago(playlist.updatedAt, context),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium!
                                        .copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              noItemsFoundIndicatorBuilder: (context) => Center(
                child: Text(t(context)!.thisChannelDoesNotHavePlaylists),
              ),
            ),
          );
        },
      ),
    );
  }
}
