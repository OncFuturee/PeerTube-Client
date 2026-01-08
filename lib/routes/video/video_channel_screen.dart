import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:readmore/readmore.dart';

class VideoChannelScreen extends ConsumerWidget {
  final String channelHandle;

  const VideoChannelScreen({super.key, required this.channelHandle});

  @override
  Widget build(context, ref) {
    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) {
        late String host;
        if (account.isLocal) {
          host = ref.watch(currentPlatformNonNullableProvider).host;
        } else {
          host = account.host;
        }
        return Stack(
          children: [
            TabbedPageScaffold(
              appBar: AppBar(
                title: ContextualAppBarTitle(),
                titleSpacing: 0,
                actions: const [AccountAction()],
              ),
              tabTitles: [
                VideosTabTitleForChannel(channelHandle: channelHandle),
                PlaylistsTabTitleForChannel(channelHandle: channelHandle),
              ],
              headerContent: AsyncValueWidget(
                value: ref.watch(videoChannelDetailsProvider(channelHandle)),
                dataBuilder: (channelDetails) {
                  final asyncConfig = ref.watch(
                    configServerProvider(host: channelDetails.host),
                  );
                  final colorScheme = Theme.of(context).colorScheme;
                  final textTheme = Theme.of(context).textTheme;
                  return Stack(
                    children: [
                      if (channelDetails.banners.isNotEmpty)
                        CustomCachedNetworkImage(
                          semanticLabel: t(context)!.videoChannelBanner,
                          imageUrl: buildUri(
                            host,
                            getImagePathForSize(
                              channelDetails.banners,
                              MediaQuery.of(context).size.width,
                            )!,
                          ).toString(),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 50),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                AvatarBuilder(
                                  host: ref
                                      .read(networkServiceProvider)
                                      .getHostWithAccount(account),
                                  name: channelDetails.displayName,
                                  size: 96,
                                  actorImageList: channelDetails.avatars,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width -
                                            200,
                                        child: MarqueeWidget(
                                          direction: Axis.horizontal,
                                          child: Text(
                                            channelDetails.displayName,
                                            style: textTheme.headlineLarge,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '@${channelDetails.name}',
                                        style: textTheme.displaySmall!.copyWith(
                                          color: colorScheme.onSecondary,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Icon(
                                            LucideIcons.users,
                                            size: 16,
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            t(context)!.totalFollowers(
                                              NumberFormat.decimalPattern(
                                                ref
                                                    .watch(myLocaleProvider)
                                                    .countryCode,
                                              ).format(
                                                channelDetails.followersCount,
                                              ),
                                            ),
                                            style: textTheme.displaySmall!
                                                .copyWith(
                                                  color: colorScheme
                                                      .onSurfaceVariant,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                AsyncValueWidget(
                                  value: ref.watch(myUserProvider),
                                  loadingWidget: SizedBox.shrink(),
                                  dataBuilder: (user) {
                                    if (user == null) {
                                      return SizedBox.shrink();
                                    }
                                    var myChannel = user.isMyChannel(
                                      channelHandle,
                                    );
                                    return myChannel
                                        ? Expanded(
                                            child: Row(
                                              children: [
                                                Spacer(),
                                                AsyncValueWidget(
                                                  value: asyncConfig,
                                                  loadingWidget:
                                                      SizedBox.shrink(),
                                                  dataBuilder: (config) {
                                                    if (compareVersions(
                                                          config.serverVersion,
                                                          '8.0.0',
                                                        ) >=
                                                        0) {
                                                      return CustomBottomSheetMenuButton(
                                                        icon: Icon(
                                                          LucideIcons.settings,
                                                        ),
                                                        listTiles: [
                                                          ListTile(
                                                            title: Text(
                                                              t(
                                                                context,
                                                              )!.manageTheChannel,
                                                            ),
                                                            leading: Icon(
                                                              LucideIcons
                                                                  .pencil,
                                                            ),
                                                            onTap: () {
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                              GoRouter.of(
                                                                context,
                                                              ).push(
                                                                '/creator/video-channels/manage/$channelHandle',
                                                              );
                                                            },
                                                          ),
                                                          GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                              showUnavailableFeatureDialog(
                                                                context,
                                                              );
                                                            },
                                                            child: ListTile(
                                                              enabled: false,
                                                              title: Text(
                                                                t(
                                                                  context,
                                                                )!.viewChannelActivity,
                                                              ),
                                                              leading: Icon(
                                                                LucideIcons
                                                                    .activity,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    }
                                                    return IconButton(
                                                      onPressed: () {
                                                        GoRouter.of(
                                                          context,
                                                        ).push(
                                                          '/creator/video-channels/manage/${channelDetails.name}',
                                                        );
                                                      },
                                                      icon: Icon(
                                                        LucideIcons.settings,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          )
                                        : SizedBox.shrink();
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                if (channelDetails.description != null)
                                  Expanded(
                                    flex: 2,
                                    child: ReadMoreText(
                                      channelDetails.description!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: colorScheme.onSecondary,
                                      ),
                                      trimMode: TrimMode.Line,
                                      trimLines: 3,
                                      trimCollapsedText: t(context)!.showMore,
                                      trimExpandedText:
                                          '\n${t(context)!.showLess}',
                                      moreStyle: textTheme.displayMedium!
                                          .copyWith(
                                            shadows: [
                                              Shadow(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                                offset: const Offset(0, -4),
                                              ),
                                            ],
                                            color: Colors.transparent,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                      lessStyle: textTheme.displayMedium!
                                          .copyWith(
                                            shadows: [
                                              Shadow(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                                offset: const Offset(0, -4),
                                              ),
                                            ],
                                            color: Colors.transparent,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                    ),
                                  ),
                                if (channelDetails.support != null) ...{
                                  const SizedBox(width: 16),
                                  Expanded(
                                    flex: 1,
                                    child: TextButton(
                                      child: SizedBox(
                                        height: 48,
                                        child: Center(
                                          child: Text(t(context)!.support),
                                        ),
                                      ),
                                      onPressed: () => showDialog(
                                        context: context,
                                        builder: (context) => CustomDialog(
                                          content: Padding(
                                            padding: const EdgeInsets.only(
                                              top: 4.0,
                                            ),
                                            child: CustomHtmlWidget(
                                              rawHtml: md.markdownToHtml(
                                                channelDetails.support!,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                },
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              t(context)!.videoChannelManagedBy,
                              style: textTheme.displayMedium!.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            if (channelDetails.ownerAccount != null)
                              Semantics(
                                label: channelDetails.ownerAccount!.name,
                                onTapHint: t(context)!.navigateToAccount,
                                child: GestureDetector(
                                  onTap: () => GoRouter.of(context).push(
                                    '/accounts/${channelDetails.ownerAccount!.name}${channelDetails.isLocal == false || account.host != channelDetails.host ? '@${channelDetails.host}' : ''}',
                                  ),
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minHeight: 48.0,
                                    ),
                                    child: Row(
                                      children: [
                                        AvatarBuilder(
                                          host: ref
                                              .read(networkServiceProvider)
                                              .getHostWithAccount(account),
                                          name: channelDetails
                                              .ownerAccount!
                                              .displayName,
                                          actorImageList: channelDetails
                                              .ownerAccount!
                                              .avatars,
                                          size: 41,
                                          borderRadius: 25,
                                        ),
                                        const SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              channelDetails
                                                  .ownerAccount!
                                                  .displayName,
                                              style: textTheme.headlineMedium!
                                                  .copyWith(
                                                    color: colorScheme
                                                        .onSurfaceVariant,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              '@${channelDetails.ownerAccount!.name}',
                                              style: textTheme.displaySmall!
                                                  .copyWith(
                                                    color:
                                                        colorScheme.onSecondary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            const SizedBox(height: 8),
                            if (channelDetails.isLocal == false ||
                                account.host != channelDetails.host)
                              AsyncValueWidget(
                                value: asyncConfig,
                                dataBuilder: (config) =>
                                    PlatformBannerFromConfig(
                                      host: channelDetails.host,
                                      config: config,
                                      entityType:
                                          PlatformBannerEntityType.channel,
                                    ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              tabViews: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          // Padding(
                          //   padding: const EdgeInsets.all(16.0),
                          //   child: Row(
                          //     children: [
                          //       Container(
                          //         decoration: BoxDecoration(
                          //           border: Border.all(
                          //             color: Theme.of(context)
                          //                 .colorScheme
                          //                 .surfaceContainerHighest,
                          //           ),
                          //           shape: BoxShape.circle,
                          //         ),
                          //         child: IconButton(
                          //           onPressed: () => {},
                          //           icon: const Icon(
                          //             LucideIcons.settings2,
                          //             semanticLabel: 'Filter',
                          //           ),
                          //         ),
                          //       ),
                          //       const SizedBox(
                          //         width: 8.0,
                          //       ),
                          //       const Expanded(
                          //         child: CustomTextField(
                          //           labelText: 'Search on',
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    VideoList(
                      videoFetcher: VideoFetcher(
                        fetch: (pageKey, pageSize) => ref
                            .read(videoServiceProvider)
                            .getVideoChannelVideos(
                              channelHandle,
                              pageKey,
                              pageSize,
                            ),
                      ),
                      showChannel: false,
                      host: host,
                      listType: VideoListType.sliverList,
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(height: account.isLocal ? 0 : 80),
                    ),
                  ],
                ),
                PlaylistsListView(handle: channelHandle, account: account),
              ],
            ),
            if (!account.isLocal)
              AsyncValueWidget(
                value: ref.watch(myUserProvider),
                loadingWidget: SizedBox.shrink(),
                dataBuilder: (user) {
                  if (user == null) {
                    return SizedBox.shrink();
                  }
                  var myChannel = user.isMyChannel(channelHandle);
                  return myChannel
                      ? SizedBox.shrink()
                      : Stack(
                          children: [
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              height: 100,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Theme.of(
                                        context,
                                      ).colorScheme.surfaceContainerLowest,
                                    ],
                                    stops: [0.0, 1.0],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 20,
                              left: 0,
                              right: 0,
                              child: SafeArea(
                                child: Center(
                                  child: CustomFutureBuilder(
                                    onError: (error) => Text(error.toString()),
                                    future: ref
                                        .read(subscriptionDatasourceProvider)
                                        .checkSubscription([channelHandle]),
                                    onData: (map) {
                                      return SubscribeButton(
                                        subscriptionId: channelHandle,
                                        initialSubscribed: map[channelHandle]!,
                                        useElevatedButton: true,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                },
              ),
          ],
        );
      },
    );
  }
}

class VideosTabTitleForChannel extends ConsumerWidget {
  final String channelHandle;

  const VideosTabTitleForChannel({required this.channelHandle, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTotalVideos = ref.watch(
      totalDataProvider('/video-channels/$channelHandle/videos'),
    );
    final locale = ref.watch(myLocaleProvider).languageCode;

    return asyncTotalVideos.when(
      data: (count) => TabTitle(
        title: t(
          context,
        )!.totalVideos(NumberFormat.decimalPattern(locale).format(count)),
      ),
      loading: () => TabTitle(title: t(context)!.videos),
      error: (_, _) => TabTitle(title: t(context)!.videos),
    );
  }
}

class PlaylistsTabTitleForChannel extends ConsumerWidget {
  final String channelHandle;

  const PlaylistsTabTitleForChannel({required this.channelHandle, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTotalPlaylists = ref.watch(
      totalDataProvider('/video-channels/$channelHandle/video-playlists'),
    );
    final locale = ref.watch(myLocaleProvider).languageCode;

    return asyncTotalPlaylists.when(
      data: (count) => TabTitle(
        title: count == 0
            ? t(context)!.playlists
            : count == 1
            ? t(context)!.onePlaylist
            : t(context)!.totalPlaylists(
                NumberFormat.decimalPattern(locale).format(count),
              ),
      ),
      loading: () => TabTitle(title: t(context)!.playlists),
      error: (_, _) => TabTitle(title: t(context)!.playlists),
    );
  }
}
