import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/player/video_player_controls.dart';
import 'package:peertube/features/video/player/video_player_providers.dart';
import 'package:peertube/features/video/player/video_progress_indicator.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/features/video/video_resolution_enum.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

class PeerTubeVideoPlayer extends ConsumerWidget {
  const PeerTubeVideoPlayer({super.key, this.showControls = true});

  final bool showControls;

  @override
  Widget build(context, ref) {
    final videoPlayerController = ref.watch(myVideoPlayerControllerProvider);

    if (videoPlayerController == null ||
        !videoPlayerController.value.isInitialized) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          color: Colors.black,
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final isLive = ref.watch(
      selectedVideoDetailsProvider.select((video) {
        return video?.isLive ?? false;
      }),
    );

    final previewPath = ref.watch(
      selectedVideoDetailsProvider.select((video) {
        return video?.previewPath;
      }),
    );

    final isDownloadAudioOnly = ref.watch(
      selectedDownloadEntryProvider.select((async) {
        return async.asData?.value.audioOnly ?? false;
      }),
    );

    final isVideoAudioOnly =
        ref.watch(selectectResolutionProvider) == VideoResolution.noVideo;

    final isAudioOnly = isDownloadAudioOnly || isVideoAudioOnly;

    if (videoPlayerController.value.isInitialized) {
      double aspectRatio = videoPlayerController.value.aspectRatio;
      if (aspectRatio < 1 || isAudioOnly) {
        aspectRatio = 16 / 9;
      }

      return Container(
        alignment: Alignment.topCenter,
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: aspectRatio,
              child: Stack(
                children: [
                  isAudioOnly
                      ? Container(
                          margin: EdgeInsets.only(
                            bottom: showControls
                                ? videoProgressIndicatorHeight / 2
                                : 0.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            image: isDownloadAudioOnly
                                ? DecorationImage(
                                    image: FileImage(
                                      File(
                                        ref
                                            .read(selectedDownloadEntryProvider)
                                            .value!
                                            .previewPath!,
                                      ),
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : ref
                                      .watch(currentConnectedAccountProvider)
                                      .when(
                                        data: (account) {
                                          return DecorationImage(
                                            image: NetworkImage(
                                              buildUri(
                                                ref
                                                    .read(
                                                      networkServiceProvider,
                                                    )
                                                    .getHostWithAccount(
                                                      account,
                                                    ),
                                                previewPath ?? '',
                                              ).toString(),
                                            ),
                                            fit: BoxFit.cover,
                                          );
                                        },
                                        loading: () => null,
                                        error: (_, _) => null,
                                      ),
                          ),

                          child: Center(
                            child: AspectRatio(
                              aspectRatio:
                                  videoPlayerController.value.aspectRatio,
                              child: VideoPlayer(videoPlayerController),
                            ),
                          ),
                        )
                      : Container(
                          margin: EdgeInsets.only(
                            bottom: showControls
                                ? videoProgressIndicatorHeight / 2
                                : 0.0,
                          ),
                          color: Colors.black,
                          child: Center(
                            child: AspectRatio(
                              aspectRatio:
                                  videoPlayerController.value.aspectRatio,
                              child: VideoPlayer(videoPlayerController),
                            ),
                          ),
                        ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: ValueListenableBuilder<VideoPlayerValue>(
                      valueListenable: videoPlayerController,
                      builder: (context, value, child) => ClosedCaption(
                        text: value.caption.text,
                        textStyle: Theme.of(
                          context,
                        ).textTheme.displayLarge!.copyWith(color: Colors.white),
                      ),
                    ),
                  ),

                  if (showControls)
                    CustomControls(
                      videoPlayerController: videoPlayerController,
                      isLive: isLive,
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }
}

class FullScreenPlayer extends ConsumerWidget {
  final VideoPlayerController videoController;

  const FullScreenPlayer({required this.videoController, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLive = ref.watch(
      selectedVideoDetailsProvider.select((video) {
        return video?.isLive ?? false;
      }),
    );

    final previewPath = ref.watch(
      selectedVideoDetailsProvider.select((video) {
        return video?.previewPath;
      }),
    );

    final isDownloadAudioOnly = ref.watch(
      selectedDownloadEntryProvider.select((async) {
        return async.asData?.value.audioOnly ?? false;
      }),
    );

    final isVideoAudioOnly =
        ref.watch(selectectResolutionProvider) == VideoResolution.noVideo;

    final isAudioOnly = isDownloadAudioOnly || isVideoAudioOnly;

    return Scaffold(
      body: Stack(
        children: [
          isAudioOnly
              ? Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    image: isDownloadAudioOnly
                        ? DecorationImage(
                            image: FileImage(
                              File(
                                ref
                                    .read(selectedDownloadEntryProvider)
                                    .value!
                                    .previewPath!,
                              ),
                            ),
                            fit: BoxFit.cover,
                          )
                        : ref
                              .watch(currentConnectedAccountProvider)
                              .when(
                                data: (account) {
                                  return DecorationImage(
                                    image: NetworkImage(
                                      buildUri(
                                        ref
                                            .read(networkServiceProvider)
                                            .getHostWithAccount(account),
                                        previewPath ?? '',
                                      ).toString(),
                                    ),
                                    fit: BoxFit.cover,
                                  );
                                },
                                loading: () => null,
                                error: (_, _) => null,
                              ),
                  ),

                  child: Center(
                    child: AspectRatio(
                      aspectRatio: videoController.value.aspectRatio,
                      child: VideoPlayer(videoController),
                    ),
                  ),
                )
              : Container(
                  color: Colors.black,
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: videoController.value.aspectRatio,
                      child: VideoPlayer(videoController),
                    ),
                  ),
                ),
          ValueListenableBuilder<VideoPlayerValue>(
            valueListenable: videoController,
            builder: (context, value, child) => ClosedCaption(
              text: value.caption.text,
              textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.normal,
                color: Colors.white,
              ),
            ),
          ),
          CustomControls(
            videoPlayerController: videoController,
            isLive: isLive,
            isFullScreen: true,
          ),
        ],
      ),
    );
  }
}
