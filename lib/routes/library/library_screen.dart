import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

final libraryScreenKeyProvider = StateProvider<Key>((ref) => UniqueKey());

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    final key = ref.watch(libraryScreenKeyProvider);
    return Scaffold(
      key: key,
      appBar: AppBar(
        title: Text(t(context)!.library),
        actions: const [AccountAction()],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(libraryScreenKeyProvider.notifier).state = UniqueKey();
        },
        child: AsyncValueWidget(
          value: ref.watch(currentConnectedAccountProvider),
          dataBuilder: (account) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                TextButton(
                                  onPressed: () => GoRouter.of(context).push(
                                    account.isLocal
                                        ? '/library/local-history'
                                        : '/library/my-history',
                                  ),
                                  style: TextButton.styleFrom(
                                    minimumSize: const Size(0, 60),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          LucideIcons.history,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          t(context)!.history,
                                          style: textTheme.headlineMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                TextButton(
                                  onPressed: () => GoRouter.of(
                                    context,
                                  ).push('/library/downloads'),
                                  style: TextButton.styleFrom(
                                    minimumSize: const Size(0, 60),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          LucideIcons.download,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              t(context)!.downloads,
                                              style: textTheme.headlineMedium,
                                            ),
                                            Text(
                                              t(context)!.totalVideos(
                                                NumberFormat.decimalPattern(
                                                  ref
                                                      .watch(myLocaleProvider)
                                                      .languageCode,
                                                ).format(
                                                  ref.watch(
                                                    downloadEntriesProvider.select((
                                                      entries,
                                                    ) {
                                                      return entries.values
                                                          .where(
                                                            (entry) =>
                                                                entry
                                                                    .accountId ==
                                                                account.id,
                                                          )
                                                          .length;
                                                    }),
                                                  ),
                                                ),
                                              ),
                                              style: textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  t(context)!.myPlaylists,
                                  style: textTheme.headlineLarge,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (!account.isLocal)
                                Flexible(
                                  flex: 0,
                                  child: IconButton(
                                    onPressed: () => GoRouter.of(
                                      context,
                                    ).push('/playlists/add'),
                                    icon: const Icon(LucideIcons.plusCircle),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          account.isLocal
                              ? AsyncValueWidget(
                                  value: ref.watch(
                                    localWatchLaterPlaylistProvider,
                                  ),
                                  dataBuilder: (watchLaterList) {
                                    return Row(
                                      children: [
                                        PlaylistMiniature(
                                          name: 'Watch later',
                                          thumbnailUrl: watchLaterList.isEmpty
                                              ? null
                                              : buildUri(
                                                  watchLaterList[0].host,
                                                  watchLaterList[0]
                                                          .previewPath ??
                                                      '',
                                                ).toString(),
                                          videoCount: watchLaterList.length,
                                          onTap: () => GoRouter.of(
                                            context,
                                          ).push('/library/playlists/1'),
                                        ),
                                      ],
                                    );
                                  },
                                )
                              : PlaylistsListView(
                                  handle: account.username,
                                  account: account,
                                  isHorizontal: true,
                                  sourceType:
                                      PlaylistListViewSourceType.account,
                                ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                    if (!account.isLocal) ...[
                      Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Text(
                          t(context)!.mySubscriptions,
                          style: textTheme.headlineLarge,
                        ),
                      ),
                      CarousselSubscription(account: account),
                    ],
                  ],
                ),
              ),
              if (!account.isLocal)
                ref
                    .watch(videoFilterProvider(screen: 'librarySubscription'))
                    .when(
                      data: (params) => VideoList(
                        videoFetcher: VideoFetcher(
                          fetch: (pageKey, pageSize) => ref
                              .read(subscriptionDatasourceProvider)
                              .fetchVideoSubscriptions(
                                videoParams: params.copyWith(
                                  start: pageKey,
                                  count: pageSize,
                                ),
                              ),
                        ),
                        host: account.host,
                        showNotificationBubble: true,
                        listType: VideoListType.sliverList,
                      ),
                      loading: () => const SliverFillRemaining(
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, stack) => SliverFillRemaining(
                        child: Center(child: Text('Error: $error')),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
