import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/player/controls_providers.dart';
import 'package:peertube/features/video/player/video_player_providers.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

const double videoProgressIndicatorHeight = 50.0;

const videoProgressColors = VideoProgressColors(
  playedColor: orange500,
  bufferedColor: beige600,
  backgroundColor: brown300,
);

class CustomVideoProgressIndicator extends ConsumerStatefulWidget {
  const CustomVideoProgressIndicator({
    super.key,
    required this.chaptersTimecodes,
  });

  final List<int> chaptersTimecodes;

  @override
  ConsumerState<CustomVideoProgressIndicator> createState() =>
      _CustomVideoProgressIndicatorState();
}

class _CustomVideoProgressIndicatorState
    extends ConsumerState<CustomVideoProgressIndicator> {
  _CustomVideoProgressIndicatorState() {
    listener = () {
      if (!mounted) {
        return;
      }
      setState(() {});
    };
  }

  late VoidCallback listener;

  int? _initialSeekPosition;

  @override
  void initState() {
    super.initState();
    final controller = ref.read(myVideoPlayerControllerProvider);

    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    controller.addListener(listener);
  }

  @override
  void deactivate() {
    final controller = ref.read(myVideoPlayerControllerProvider);

    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    controller.removeListener(listener);
    super.deactivate();
  }

  Color _getChapterColor(int chapterPosition, int playedPosition) {
    if (chapterPosition <= playedPosition) {
      return videoProgressColors.playedColor;
    } else {
      return videoProgressColors.bufferedColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(myVideoPlayerControllerProvider);

    Widget progressIndicator;
    if (controller != null && controller.value.isInitialized) {
      final int duration = controller.value.duration.inMilliseconds;
      final int position = controller.value.position.inMilliseconds;

      int maxBuffering = 0;
      for (final DurationRange range in controller.value.buffered) {
        final int end = range.end.inMilliseconds;
        if (end > maxBuffering) {
          maxBuffering = end;
        }
      }

      final double progress = position / duration;

      final widthScreen = MediaQuery.of(context).size.width;
      progressIndicator = SizedBox(
        height: videoProgressIndicatorHeight,
        width: widthScreen,
        child: Stack(
          children: <Widget>[
            Center(
              child: SizedBox(
                height: 6,
                child: LinearProgressIndicator(
                  value: maxBuffering / duration,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    videoProgressColors.bufferedColor,
                  ),
                  backgroundColor: videoProgressColors.backgroundColor,
                ),
              ),
            ),
            Center(
              child: SizedBox(
                height: 6.0,
                child: LinearProgressIndicator(
                  value: progress,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    videoProgressColors.playedColor,
                  ),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
            ...widget.chaptersTimecodes.map((chapter) {
              final double chapterPosition = (chapter * 1000) / duration;
              final Color chapterColor = _getChapterColor(
                chapter * 1000,
                position,
              );

              return Positioned(
                left: widthScreen * chapterPosition - 6,
                height: videoProgressIndicatorHeight,
                child: Container(
                  width: 12.0,
                  height: 12.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                    border: Border.all(color: chapterColor, width: 3.0),
                  ),
                ),
              );
            }),
            Positioned(
              left: widthScreen * progress - 10,
              height: videoProgressIndicatorHeight,
              child: Container(
                width: videoProgressIndicatorHeight / 2,
                height: videoProgressIndicatorHeight / 2,
                decoration: BoxDecoration(
                  color: videoProgressColors.playedColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: videoProgressColors.playedColor.withValues(
                        alpha: 0.6,
                      ),
                      spreadRadius: 3,
                      blurRadius: 10,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      progressIndicator = SizedBox(
        height: 6.0,
        child: LinearProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            videoProgressColors.playedColor,
          ),
          backgroundColor: videoProgressColors.backgroundColor,
        ),
      );
    }

    return Semantics(
      label: t(context)!.videoProgressIndicator,
      onIncrease: () {
        final controller = ref.read(myVideoPlayerControllerProvider);
        if (controller != null && controller.value.isInitialized) {
          final newPosition =
              controller.value.position + const Duration(seconds: 10);
          controller.seekTo(
            newPosition < controller.value.duration
                ? newPosition
                : controller.value.duration,
          );
        }
      },
      onDecrease: () {
        final controller = ref.read(myVideoPlayerControllerProvider);
        if (controller != null && controller.value.isInitialized) {
          final newPosition =
              controller.value.position - const Duration(seconds: 10);
          controller.seekTo(
            newPosition > Duration.zero ? newPosition : Duration.zero,
          );
        }
      },
      child: GestureDetector(
        onTapDown: _handleTap,
        onHorizontalDragStart: _handleHorizontalDragStart,
        onHorizontalDragUpdate: _handleHorizontalDragUpdate,
        onHorizontalDragEnd: _handleHorizontalDragEnd,
        child: progressIndicator,
      ),
    );
  }

  void _handleTap(TapDownDetails details) {
    final controller = ref.read(myVideoPlayerControllerProvider);

    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    _seekToRelativePosition(details.globalPosition, controller, true);
    ref.read(dragPositionProvider.notifier).update((_) => null);
  }

  void _handleHorizontalDragStart(DragStartDetails details) {
    final controller = ref.read(myVideoPlayerControllerProvider);
    ref.read(showControlsProvider.notifier).showPermanently();
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    _initialSeekPosition = controller.value.position.inSeconds;
  }

  void _handleHorizontalDragEnd(DragEndDetails details) {
    final controller = ref.read(myVideoPlayerControllerProvider);

    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    ref.read(dragPositionProvider.notifier).update((_) => null);
    if (controller.value.position != controller.value.duration) {
      if (_initialSeekPosition != null) {
        final int finalSeekPosition = controller.value.position.inSeconds;
        final int seekDifference = finalSeekPosition - _initialSeekPosition!;
        ref
            .read(myVideoPlayerControllerProvider.notifier)
            .play(wasSeeking: seekDifference.abs() > 3);
      }
    }
    ref.read(showControlsProvider.notifier).showTemporarily();
  }

  void _handleHorizontalDragUpdate(DragUpdateDetails details) {
    final controller = ref.read(myVideoPlayerControllerProvider);

    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    _seekToRelativePosition(details.globalPosition, controller, false);
  }

  void _seekToRelativePosition(
    Offset globalPosition,
    VideoPlayerController controller,
    bool notifyWatching,
  ) {
    final RenderBox box = context.findRenderObject()! as RenderBox;
    final Offset tapPos = box.globalToLocal(globalPosition);
    final double relative = tapPos.dx / box.size.width;
    final Duration position = controller.value.duration * relative;
    ref
        .read(myVideoPlayerControllerProvider.notifier)
        .seekTo(position, notifyWatching: notifyWatching);
    ref.read(dragPositionProvider.notifier).update((_) => relative);
  }
}
