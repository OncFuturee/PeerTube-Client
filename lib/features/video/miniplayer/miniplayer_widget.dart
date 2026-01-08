import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/miniplayer/miniplayer_providers.dart';
import 'package:peertube/features/video/player/play_button.dart';
import 'package:peertube/features/video/player/video_player.dart';
import 'package:peertube/features/video/player/video_player_providers.dart';
import 'package:peertube/features/video/player/video_progress_indicator.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/routes/router.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

class PeerTubeMiniPlayer extends ConsumerWidget {
  const PeerTubeMiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ref.watch(goRouterProvider).state.topRoute;

    Widget buildMiniPlayer({
      required String videoUuid,
      required String videoTitle,
      required String channelName,
      required String routePath,
      required VoidCallback onClosed,
    }) {
      final VideoPlayerController? videoPlayerController = ref.watch(
        myVideoPlayerControllerProvider,
      );

      if (videoPlayerController == null) return SizedBox.shrink();

      return Dismissible(
        key: ValueKey(videoUuid),
        direction: DismissDirection.down,
        onDismissed: (_) => onClosed(),
        child: GestureDetector(
          onTap: () => GoRouter.of(context).push(routePath),
          child: Container(
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 50,
                          child: PeerTubeVideoPlayer(showControls: false),
                        ),
                        PlayButton(
                          backgroundColor: Colors.black.withAlpha(50),
                          size: 32,
                        ),
                      ],
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Flexible(
                              child: Text(
                                videoTitle,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Flexible(
                              child: Text(
                                channelName,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall!
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        LucideIcons.x,
                        semanticLabel: t(context)!.closeVideo,
                      ),
                      onPressed: onClosed,
                    ),
                  ],
                ),
                VideoProgressIndicator(
                  videoPlayerController,
                  allowScrubbing: false,
                  colors: videoProgressColors,
                  padding: const EdgeInsets.all(0),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final miniPlayerState = ref.watch(isMiniPlayerVisibleProvider);
    if (currentRoute?.path == 'video/:uuid' ||
        currentRoute?.path == 'video/:downloadId' ||
        miniPlayerState == MiniPlayerState.hidden) {
      return const SizedBox.shrink();
    } else if (miniPlayerState == MiniPlayerState.download) {
      return ref
          .watch(selectedDownloadEntryProvider)
          .when(
            error: (_, _) => const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            data: (downloadEntry) {
              return buildMiniPlayer(
                videoUuid: downloadEntry.uuid,
                videoTitle: downloadEntry.name,
                channelName: downloadEntry.channelName,
                routePath: '/library/downloads/video/${downloadEntry.id!}',
                onClosed: () async => await ref
                    .read(selectedDownloadEntryProvider.notifier)
                    .clear(),
              );
            },
          );
    }
    final selectedVideo = ref.watch(selectedVideoDetailsProvider);
    return selectedVideo == null
        ? const SizedBox.shrink()
        : buildMiniPlayer(
            videoUuid: selectedVideo.uuid,
            videoTitle: selectedVideo.name,
            channelName: selectedVideo.channel.name,
            routePath: '/video/${selectedVideo.uuid}',
            onClosed: () async =>
                await ref.read(selectedVideoDetailsProvider.notifier).clear(),
          );
  }
}
