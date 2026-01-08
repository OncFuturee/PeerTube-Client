import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/download/downlad_list_tile.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class MyVideoList extends ConsumerStatefulWidget {
  final VideoParams params;
  final ConnectedAccountSQL account;
  const MyVideoList({required this.params, required this.account, super.key});

  @override
  ConsumerState<MyVideoList> createState() => _MyVideoListState();
}

class _MyVideoListState extends ConsumerState<MyVideoList> {
  Widget _buildVideoItem(BuildContext context, WidgetRef ref, Video video) {
    return GestureDetector(
      onTap: () {
        ref.read(selectedVideoProvider.notifier).update((_) => video);
        ref.invalidate(myPlaylistStateProvider);
        GoRouter.of(context).push('/video/${video.uuid}');
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              height: 68,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: CustomCachedNetworkImage(
                      imageUrl: buildUri(
                        video.account.host,
                        video.previewPath ?? '',
                      ).toString(),
                      height: 68,
                      width: 120,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 6,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(5),
                        ),
                        color: Theme.of(
                          context,
                        ).colorScheme.surface.withValues(alpha: 0.8),
                      ),
                      child: Text(
                        formatDuration(Duration(seconds: video.duration)),
                        semanticsLabel: Duration(
                          seconds: video.duration,
                        ).toString(),
                        style: Theme.of(context).textTheme.labelMedium!
                            .copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${t(context)!.totalViews(NumberFormat.decimalPattern(ref.watch(myLocaleProvider).countryCode).format(video.views))} ⋅ ${video.privacy.label}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    video.channel.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            CustomBottomSheetMenuButton(
              listTiles: [
                ListTile(
                  leading: const Icon(LucideIcons.pencil),
                  title: Text(t(context)!.edit),
                  onTap: () async {
                    Navigator.of(context).pop();
                    await GoRouter.of(
                      context,
                    ).push('/creator/videos/update/manage/${video.uuid}');
                    _pagingController.refresh();
                  },
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                    showUnavailableFeatureDialog(context);
                  },
                  child: ListTile(
                    enabled: false,
                    title: Text(t(context)!.viewVideoActivity),
                    leading: Icon(LucideIcons.activity),
                  ),
                ),
                DownloadListTile(
                  video: video,
                  account: widget.account,
                  isOnSepiaSearch: false,
                ),
                ListTile(
                  leading: const Icon(LucideIcons.listPlus),
                  title: Text(t(context)!.saveToPlaylist),
                  onTap: () {
                    Navigator.pop(context);
                    final miniPlayerState = ref.read(
                      isMiniPlayerVisibleProvider,
                    );
                    if (miniPlayerState != MiniPlayerState.hidden) {
                      ref
                          .read(isMiniPlayerVisibleProvider.notifier)
                          .update((_) => MiniPlayerState.hidden);
                    }
                    handleSaveToPlaylist(context, videoUuid: video.uuid).then((
                      _,
                    ) {
                      if (miniPlayerState != MiniPlayerState.hidden) {
                        ref
                            .read(isMiniPlayerVisibleProvider.notifier)
                            .update((_) => miniPlayerState);
                      }
                    });
                  },
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                    showUnavailableFeatureDialog(context);
                  },
                  child: ListTile(
                    enabled: false,
                    leading: const Icon(LucideIcons.user),
                    title: Text(t(context)!.changeOwnership),
                  ),
                ),
                ListTile(
                  leading: Icon(
                    LucideIcons.trash2,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    t(context)!.delete,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) => CustomAlertDialog(
                        title: t(context)!.confirmation,
                        textContent: t(context)!.deleteVideoConfirmation,
                        onConfirm: () async {},
                      ),
                    );
                    if (confirm == true) {
                      try {
                        await ref
                            .read(videoManageDatasourceProvider)
                            .deleteVideo(video.uuid);

                        _pagingController.refresh();

                        if (context.mounted) {
                          CustomSnackbar.show(
                            context,
                            message: t(context)!.videoDeletedSuccessfully,
                            isSuccess: true,
                          );
                          Navigator.of(context).pop();
                        }
                      } on Exception catch (e) {
                        if (context.mounted) {
                          CustomSnackbar.show(
                            context,
                            message: t(context)!.error(e.toString()),
                            isSuccess: false,
                          );
                        }
                      }
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static const _pageSize = 20;
  late final _pagingController = PagingController<int, Video>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) async {
      if (!mounted) return [];
      return ref
          .read(userDatasourceProvider)
          .fetchMyUserVideos(
            videoParams: widget.params.copyWith(
              start: (pageKey - 1) * _pageSize,
              count: _pageSize,
            ),
          );
    },
  );

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    return PagingListener(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedSliverList<int, Video>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<Video>(
            itemBuilder: (context, video, index) =>
                _buildVideoItem(context, ref, video),

            firstPageProgressIndicatorBuilder: (_) => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),

            newPageProgressIndicatorBuilder: (_) => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),

            firstPageErrorIndicatorBuilder: (_) => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('Error loading videos')),
            ),

            noItemsFoundIndicatorBuilder: (_) => Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text(t(context)!.noVideosHaveBeenUploadedYet),
              ),
            ),
          ),
        );
      },
    );
  }
}
