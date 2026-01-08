import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/player/controls_providers.dart';
import 'package:peertube/features/video/player/video_player_providers.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

class PlayButton extends ConsumerWidget {
  final double? size;
  final EdgeInsetsGeometry? padding;
  final Color backgroundColor;

  const PlayButton({
    super.key,
    this.size,
    this.padding,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoPlayerController = ref.watch(myVideoPlayerControllerProvider);
    if (videoPlayerController == null) return SizedBox.shrink();

    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: videoPlayerController,
      builder: (context, value, child) {
        final isPlaying = value.isPlaying;
        final notifier = ref.read(myVideoPlayerControllerProvider.notifier);
        return IconButton(
          onPressed: () {
            if (isPlaying) {
              notifier.pause();
              ref.read(showControlsProvider.notifier).showPermanently();
            } else {
              notifier.play();
              ref.read(showControlsProvider.notifier).showTemporarily();
            }
          },
          padding: EdgeInsets.all(size == null ? 20 : size! * 0.15),
          constraints: const BoxConstraints(),
          splashRadius: 24,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(backgroundColor),
          ),
          iconSize: size,
          icon: Icon(
            isPlaying ? Icons.pause : Icons.play_arrow,
            semanticLabel: isPlaying
                ? t(context)!.pauseVideo
                : t(context)!.playVideo,
            color: Colors.white,
          ),
        );
      },
    );
  }
}
