import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/connected_account/connected_account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class VideoLoadingScreen extends ConsumerWidget {
  final String videoUuid;
  final Video? video;

  const VideoLoadingScreen({required this.videoUuid, this.video, super.key});

  @override
  Widget build(context, ref) {
    return Dismissible(
      direction: DismissDirection.down,
      key: Key(videoUuid),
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
          return Dismissible(
            direction: DismissDirection.down,
            key: Key(videoUuid),
            onDismissed: (_) {
              final navigator = Navigator.of(context);
              if (navigator.canPop()) {
                navigator.pop();
              } else {
                GoRouter.of(context).go('/platform');
              }
            },
            child: TabbedPageScaffold(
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
                CommentsTabTitle(videoUuid: videoUuid),
                TabTitle(title: t(context)!.similarVideos),
              ],
              tabViews: [const SizedBox.shrink(), const SizedBox.shrink()],
              headerContent: Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          color: Colors.black,
                          child: const Center(
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                      ),
                      VideoInfo(video: video, account: account),
                      VideoChannelMiniatureLoading(
                        isSubscribed: null,
                        showStatsAndDescription: false,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
