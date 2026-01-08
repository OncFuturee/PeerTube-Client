import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';

class VideoScreen extends ConsumerStatefulWidget {
  const VideoScreen({
    super.key,
    required this.videoUuid,
    required this.videoDetails,
    required this.key1,
  });

  final String videoUuid;
  final GlobalKey<State<StatefulWidget>> key1;
  final VideoDetails videoDetails;

  @override
  ConsumerState<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends ConsumerState<VideoScreen> {
  late final ProviderSubscription _orientationSub;

  @override
  void initState() {
    super.initState();
    _orientationSub = ref.listenManual(currentNativeOrientationProvider, (
      previous,
      current,
    ) {
      final currentRoute = ref.read(goRouterProvider).state.topRoute;

      final isLandscape =
          current.deviceOrientation == DeviceOrientation.landscapeLeft ||
          current.deviceOrientation == DeviceOrientation.landscapeRight;

      if (currentRoute?.path != 'video/:uuid') {
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      }
      // Clicking the exit full-screen button or popping the full screen sets only portrait orientation
      // to ensure the video screen is displayed correctly, even if the device is physically in lanscape mode.
      // If the user rotates the device from landscape to portrait and back to landscape,
      // we want to enter full-screen mode and re-enable landscape orientations.
      else if ((previous?.deviceOrientation == DeviceOrientation.portraitUp &&
          isLandscape)) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
          DeviceOrientation.portraitUp,
        ]);
      }
    });
  }

  @override
  void dispose() {
    _orientationSub.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final videoDetails = widget.videoDetails;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          return;
        }
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
        Navigator.pop(context);
      },
      child: Stack(
        children: [
          Dismissible(
            direction: DismissDirection.down,
            key: Key(widget.videoUuid),
            onDismissed: (_) {
              final navigator = Navigator.of(context);
              if (navigator.canPop()) {
                navigator.pop();
              } else {
                GoRouter.of(context).go('/platform');
              }
            },
            child: AsyncValueWidget(
              value: ref.watch(currentConnectedAccountProvider),
              dataBuilder: (account) {
                return TabbedPageScaffold(
                  appBar: AppBar(
                    leading: IconButton(
                      iconSize: 30.0,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      onPressed: () {
                        final navigator = Navigator.of(context);
                        if (navigator.canPop()) {
                          navigator.pop();
                        } else {
                          GoRouter.of(context).go('/platform');
                        }
                      },
                    ),
                    title: ContextualAppBarTitle(),
                    actions: const [AccountAction()],
                  ),
                  tabTitles: [
                    CommentsTabTitle(videoUuid: widget.videoUuid),
                    TabTitle(title: t(context)!.similarVideos),
                  ],
                  tabViews: [
                    VideoCommentListView(
                      params: CommentParams(),
                      isLocalAccount: account.isLocal,
                      videoDetails: videoDetails,
                    ),
                    VideoList(
                      videoFetcher: VideoFetcher(
                        fetch: (pageKey, pageSize) async {
                          if (!context.mounted) {
                            return const [];
                          }
                          final params = SearchVideosParams.defaultParams()
                              .copyWith(
                                search: '',
                                sort: VideoSearchSortCriteria.publishedAtDesc,
                                excludeAlreadyWatched: account.isLocal
                                    ? null
                                    : true,
                                tagsOneOf: videoDetails.tags.isNotEmpty
                                    ? videoDetails.tags
                                    : null,
                                searchTarget: account.isLocal
                                    ? VideoSearchTarget.searchIndex
                                    : VideoSearchTarget.local,
                              );
                          if (account.isLocal) {
                            final platformHistory = await ref.read(
                              platformHistoryProvider.future,
                            );
                            if (!context.mounted) {
                              return const [];
                            }
                            return ref
                                .read(searchServiceProvider)
                                .searchOnSepia(
                                  pageKey: pageKey,
                                  pageSize: pageSize,
                                  params: params,
                                  platformHistory: platformHistory,
                                );
                          } else {
                            final config = await ref.read(
                              configServerProvider(host: account.host).future,
                            );
                            if (!context.mounted) {
                              return const [];
                            }
                            return ref
                                .read(searchServiceProvider)
                                .searchOnPlatform(
                                  pageKey: pageKey,
                                  pageSize: pageSize,
                                  platformHost: account.host,
                                  params: params,
                                  config: config,
                                );
                          }
                        },
                      ),
                      isOnSepiaSearch: account.isLocal,
                      host: account.isLocal ? null : account.host,
                    ),
                  ],
                  headerContent: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          PeerTubeVideoPlayer(),
                          VideoInfo(
                            key: widget.key1,
                            videoDetails: widget.videoDetails,
                            account: account,
                          ),
                          Builder(
                            builder: (context) {
                              if (account.isLocal) {
                                return VideoChannelMiniature(
                                  videoChannel: videoDetails.channel,
                                  isSubscribed: null,
                                  showStatsAndDescription: false,
                                  host: ref
                                      .read(networkServiceProvider)
                                      .getHostWithAccount(account),
                                );
                              } else if (account.username ==
                                      videoDetails.account.name &&
                                  account.host == videoDetails.account.host) {
                                return VideoChannelMiniature(
                                  videoChannel: videoDetails.channel,
                                  isSubscribed: null,
                                  showStatsAndDescription: false,
                                  host: account.host,
                                );
                              } else {
                                return CustomFutureBuilder(
                                  future: ref
                                      .read(subscriptionDatasourceProvider)
                                      .checkSubscription([
                                        '${videoDetails.channel.name}@${videoDetails.channel.host}',
                                      ]),
                                  onData: (map) {
                                    return VideoChannelMiniature(
                                      videoChannel: videoDetails.channel,
                                      isSubscribed:
                                          map['${videoDetails.channel.name}@${videoDetails.channel.host}'],
                                      showStatsAndDescription: false,
                                      host: account.isLocal
                                          ? videoDetails.account.host
                                          : account.host,
                                    );
                                  },
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (ref.read(myPlaylistStateProvider).playlist != null)
            PlaylistBottomSheet(),
        ],
      ),
    );
  }
}
