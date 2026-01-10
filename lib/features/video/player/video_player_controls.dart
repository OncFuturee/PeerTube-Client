import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:video_player/video_player.dart';
import 'package:volume_controller/volume_controller.dart';

class CustomControls extends ConsumerStatefulWidget {
  const CustomControls({
    super.key,
    required this.videoPlayerController,
    this.isLive = false,
    this.isFullScreen = false,
  });
  final VideoPlayerController videoPlayerController;
  final bool isLive;
  final bool isFullScreen;

  @override
  ConsumerState createState() => _CustomControlsState();
}

class _CustomControlsState extends ConsumerState<CustomControls> {
  bool _showSeekAnimation = false;
  bool _showBrightnessAnimation = false;
  bool _showVolumeAnimation = false;
  double _brightness = 0.0;
  double _volume = 1.0;
  String _seekDirection = 'left';
  int _totalSeekSeconds = 0;
  double _playbackSpeed = 1.0;

  bool _isDraggingSeek = false;
  Duration _dragStartPos = Duration.zero;
  Duration _dragTargetPos = Duration.zero;
  bool _isLongPressingSpeed = false;
  double _preLongPressSpeed = 1.0;

  late final Throttler _volumeThrottler;
  late final Throttler _brightnessThrottler;

  final List<double> _playbackSpeeds = [
    0.25,
    0.5,
    0.75,
    1.0,
    1.5,
    1.75,
    2.0,
    3.0,
  ];

  void _loadInitialValues() async {
    _brightness = await ScreenBrightness.instance.application;
    VolumeController.instance.showSystemUI = false;
    _volume = await VolumeController.instance.getVolume();
  }

  @override
  void initState() {
    super.initState();
    _loadInitialValues();
    _volumeThrottler = Throttler(const Duration(milliseconds: 16));
    _brightnessThrottler = Throttler(const Duration(milliseconds: 16));
  }

  @override
  void dispose() {
    _volumeThrottler.cancel();
    _brightnessThrottler.cancel();
    super.dispose();
  }

  @override
  Widget build(context) {
    final showControls = ref.watch(showControlsProvider);
    final showControlsNotifier = ref.read(showControlsProvider.notifier);
    final chapters = ref.watch(currentChapterListProvider);

    return GestureDetector(
      onTap: () => showControlsNotifier.showTemporarily(),
      onDoubleTapDown: _handleDoubleTap,
      onHorizontalDragStart: _onHorizontalDragStart,
      onHorizontalDragUpdate: _onHorizontalDragUpdate,
      onHorizontalDragEnd: _onHorizontalDragEnd,
      onLongPressStart: _onLongPressStart,
      onLongPressEnd: _onLongPressEnd,
      onVerticalDragUpdate: widget.isFullScreen
          ? (details) => _onVerticalDragUpdate(details, context)
          : null,
      onVerticalDragStart: widget.isFullScreen
          ? (details) => _onVerticalDragStart(details, context)
          : null,
      onVerticalDragEnd: widget.isFullScreen
          ? (_) => _onVerticalDragEnd()
          : null,
      child: Stack(
        children: [
          AbsorbPointer(
            absorbing: !showControls,
            child: AnimatedOpacity(
              opacity: showControls ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Stack(
                children: [
                  _buildHitArea(),
                  _buildTopActions(),
                  Positioned(
                    bottom: 30,
                    width: MediaQuery.of(context).size.width,
                    child: _buildBottomActions(),
                  ),
                  StoryboardsLayer(
                    controller: widget.videoPlayerController,
                    showControls: showControls,
                  ),
                  Positioned(
                    bottom: 0,
                    child: CustomVideoProgressIndicator(
                      chaptersTimecodes: chapters
                          .map((chapter) => chapter.timecode)
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildSeekAnimation(),
          _buildBrightnessAnimation(),
          _buildVolumeAnimation(),
          _buildDragSeekOverlay(),
          _buildSpeedUpOverlay(),
        ],
      ),
    );
  }

  void _seekVideo(int seconds) {
    final controller = widget.videoPlayerController;
    final currentPosition = controller.value.position;
    final totalDuration = controller.value.duration;

    int targetPosition = currentPosition.inSeconds + seconds;

    if (targetPosition < 0) {
      targetPosition = 0;
    } else if (targetPosition > totalDuration.inSeconds) {
      targetPosition = totalDuration.inSeconds;
    }
    ref
        .read(myVideoPlayerControllerProvider.notifier)
        .seekTo(Duration(seconds: targetPosition));

    setState(() {
      _showSeekAnimation = true;
      _seekDirection = seconds < 0 ? 'left' : 'right';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        _showSeekAnimation = false;
      });

      Future.delayed(const Duration(milliseconds: 350), () {
        if (!mounted) return;
        setState(() {
          _totalSeekSeconds = 0;
        });
      });
    });
  }

  void _handleDoubleTap(TapDownDetails details) {
    double screenWidth = MediaQuery.of(context).size.width;
    double tapPosition = details.localPosition.dx;
    int seekSeconds = 10;

    if (tapPosition < screenWidth / 3) {
      // Left double tap, rewind 10 seconds
      _totalSeekSeconds -= seekSeconds;
      _seekVideo(_totalSeekSeconds);
    } else if (tapPosition > 2 * screenWidth / 3) {
      // Right double tap, forward 10 seconds
      _totalSeekSeconds += seekSeconds;
      _seekVideo(_totalSeekSeconds);
    } else {
      // Center double tap to pause/play
      widget.videoPlayerController.value.isPlaying
          ? ref.read(myVideoPlayerControllerProvider.notifier).pause()
          : ref.read(myVideoPlayerControllerProvider.notifier).play();
      ref.read(showControlsProvider.notifier).showTemporarily();
    }
  }

  void _onHorizontalDragStart(DragStartDetails details) {
    if (!widget.videoPlayerController.value.isInitialized) return;
    _dragStartPos = widget.videoPlayerController.value.position;
    _dragTargetPos = _dragStartPos;
    setState(() {
      _isDraggingSeek = true;
    });
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (!_isDraggingSeek) return;
    final totalDuration = widget.videoPlayerController.value.duration;
    
    // Sensitivity: 5px = 1s.
    final deltaSeconds = (details.primaryDelta ?? 0) / 5;
    
    Duration newPos = _dragTargetPos + Duration(milliseconds: (deltaSeconds * 1000).toInt());
    
    if (newPos < Duration.zero) newPos = Duration.zero;
    if (newPos > totalDuration) newPos = totalDuration;
    
    setState(() {
      _dragTargetPos = newPos;
    });
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (!_isDraggingSeek) return;
    ref.read(myVideoPlayerControllerProvider.notifier).seekTo(_dragTargetPos);
    setState(() {
      _isDraggingSeek = false;
    });
  }

  void _onLongPressStart(LongPressStartDetails details) {
    if (!widget.videoPlayerController.value.isPlaying) return;
    _preLongPressSpeed = widget.videoPlayerController.value.playbackSpeed;
    ref.read(myVideoPlayerControllerProvider.notifier).setPlaybackSpeed(2.0);
    setState(() {
      _isLongPressingSpeed = true;
    });
  }

  void _onLongPressEnd(LongPressEndDetails details) {
    if (!_isLongPressingSpeed) return;
    ref.read(myVideoPlayerControllerProvider.notifier).setPlaybackSpeed(_preLongPressSpeed);
    setState(() {
      _isLongPressingSpeed = false;
    });
  }

  Widget _buildDragSeekOverlay() {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: _isDraggingSeek ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            color: Colors.black45,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                   Text(
                     '${formatDuration(_dragTargetPos)} / ${formatDuration(widget.videoPlayerController.value.duration)}',
                     style: const TextStyle(
                       color: Colors.white,
                       fontSize: 24,
                       fontWeight: FontWeight.bold,
                     ),
                   ),
                   const SizedBox(height: 8),
                   const Text(
                     'Slide to seek',
                     style: TextStyle(color: Colors.white70),
                   ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpeedUpOverlay() {
    return Positioned(
      top: 50,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: _isLongPressingSpeed ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Column(
             children: [
               const Icon(LucideIcons.fastForward, color: Colors.white, size: 30),
               const Text("2X Speed", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
             ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeekAnimation() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: AnimatedOpacity(
            opacity: _showSeekAnimation ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: Row(
              mainAxisAlignment: _seekDirection == 'left'
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.end,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2,
                  margin: const EdgeInsets.only(bottom: 20.0),
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: _seekDirection == 'left'
                        ? const BorderRadius.only(
                            topRight: Radius.elliptical(50, 200),
                            bottomRight: Radius.elliptical(50, 200),
                          )
                        : const BorderRadius.only(
                            topLeft: Radius.elliptical(50, 200),
                            bottomLeft: Radius.elliptical(50, 200),
                          ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _seekDirection == 'left'
                            ? '$_totalSeekSeconds seconds'
                            : '+$_totalSeekSeconds seconds',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Méthode parente générique pour construire les animations
  Widget _buildControlAnimation({
    required bool showAnimation,
    required double value,
    required String label,
    required bool isVolume,
  }) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: showAnimation ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Row(
            textDirection: isVolume ? TextDirection.rtl : null,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      offset: Offset(1.0, 1.0),
                      blurRadius: 2.0,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 32.0),
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(value * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RotatedBox(
                      quarterTurns: -1,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.height / 4,
                        height: 6,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(3.0),
                          child: LinearProgressIndicator(
                            value: value,
                            backgroundColor: Colors.grey,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              isVolume && value > 0.75
                                  ? Colors.red
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Icon(
                      isVolume
                          ? (value == 0.0
                                ? LucideIcons.volumeX
                                : value < 0.5
                                ? LucideIcons.volume1
                                : LucideIcons.volume2)
                          : (value < 0.25
                                ? LucideIcons.sunDim
                                : value < 0.75
                                ? LucideIcons.sunMedium
                                : LucideIcons.sun),
                      color: Colors.white,
                      size: 48,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ),
      ),
    );
  }

  // Méthode enfant pour le volume
  Widget _buildVolumeAnimation() {
    return _buildControlAnimation(
      showAnimation: _showVolumeAnimation,
      value: _volume,
      label: t(context)!.volume,
      isVolume: true,
    );
  }

  // Méthode enfant pour la luminosité
  Widget _buildBrightnessAnimation() {
    return _buildControlAnimation(
      showAnimation: _showBrightnessAnimation,
      value: _brightness,
      label: t(context)!.brightness,
      isVolume: false,
    );
  }

  void _onVerticalDragStart(
    DragStartDetails details,
    BuildContext context,
  ) async {
    final Size size = MediaQuery.of(context).size;
    final double dx = details.localPosition.dx;
    if (dx > size.width / 2) {
      setState(() {
        _showVolumeAnimation = true;
      });
    } else {
      setState(() {
        _showBrightnessAnimation = true;
      });
    }
  }

  void _onVerticalDragUpdate(DragUpdateDetails details, BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double dx = details.localPosition.dx;
    final double dy = details.delta.dy;

    if (dx > size.width / 2) {
      // VOLUME
      final double change = -dy / size.height;
      final double target = (_volume + change).clamp(0.0, 1.0);

      _volumeThrottler(() {
        VolumeController.instance.setVolume(target);
      });

      setState(() => _volume = target);
    } else {
      // BRIGHTNESS
      final double change = 1.5 * -dy / size.height;
      final double target = (_brightness + change).clamp(0.0, 1.0);

      _brightnessThrottler(() {
        ScreenBrightness.instance.setApplicationScreenBrightness(target);
      });

      setState(() => _brightness = target);
    }
  }

  void _onVerticalDragEnd() {
    setState(() {
      _showBrightnessAnimation = false;
      _showVolumeAnimation = false;
    });
  }

  Widget _buildHitArea() {
    return GestureDetector(
      onTap: () => ref.read(showControlsProvider.notifier).hide(),
      onDoubleTapDown: _handleDoubleTap,
      onVerticalDragStart: widget.isFullScreen
          ? (details) => _onVerticalDragStart(details, context)
          : null,
      onVerticalDragUpdate: widget.isFullScreen
          ? (details) => _onVerticalDragUpdate(details, context)
          : null,
      onVerticalDragEnd: widget.isFullScreen
          ? (_) => _onVerticalDragEnd()
          : null,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xff121212).withValues(alpha: 0.8),
        ),
        margin: widget.isFullScreen
            ? null
            : const EdgeInsets.only(bottom: videoProgressIndicatorHeight / 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (ref.watch(myPlaylistStateProvider).queue.isNotEmpty)
              SkipButton(
                onPressed: () {
                  ref.read(myPlaylistStateProvider.notifier).previous();
                  final element = ref
                      .read(myPlaylistStateProvider.notifier)
                      .getCurrent();
                  ref
                      .read(selectedVideoDetailsProvider.notifier)
                      .loadSelectedVideo(
                        videoUuid: element.video.uuid,
                        startTime: element.startTimestamp,
                        endTime: element.stopTimestamp,
                      );
                },
                icon: LucideIcons.skipBack,
                rotationAngle: -0.3,
                enabled: ref.watch(myPlaylistStateProvider).hasPrevious,
              ),
            const SizedBox(width: 24),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PlayButton(
                  size: 60,
                  backgroundColor: beige300.withValues(alpha: 0.14),
                  padding: const EdgeInsets.all(10.0),
                ),
                const SizedBox(height: 50),
              ],
            ),
            const SizedBox(width: 24),
            if (ref.watch(myPlaylistStateProvider).queue.isNotEmpty)
              SkipButton(
                onPressed: () {
                  ref.read(myPlaylistStateProvider.notifier).next();
                  final element = ref
                      .read(myPlaylistStateProvider.notifier)
                      .getCurrent();
                  ref
                      .read(selectedVideoDetailsProvider.notifier)
                      .loadSelectedVideo(
                        videoUuid: element.video.uuid,
                        startTime: element.startTimestamp,
                        endTime: element.stopTimestamp,
                      );
                },
                icon: LucideIcons.skipForward,
                rotationAngle: 0.3,
                enabled: ref.watch(myPlaylistStateProvider).hasNext,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopActions() {
    final textTheme = Theme.of(context).textTheme;
    final chapters = ref.watch(currentChapterListProvider);
    final currentCaptions = ref.watch(currentCaptionsProvider);
    final captionsList = ref.watch(currentCaptionsListProvider);
    final showControlsNotifier = ref.read(showControlsProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          if (chapters.isNotEmpty) ...[
            Flexible(
              child: Row(
                children: [
                  const Icon(LucideIcons.bookOpen, size: 18, color: beige300),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: widget.videoPlayerController,
                      builder: (context, VideoPlayerValue value, _) {
                        int index = chapters.lastIndexWhere(
                          (chapter) =>
                              value.position.inSeconds >= chapter.timecode,
                        );
                        if (index == -1) return SizedBox.shrink();
                        final chapterTitle = chapters[index].title;
                        return Text(
                          '${index + 1}. $chapterTitle',
                          style: textTheme.displaySmall!.copyWith(
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
          Flexible(
            flex: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (captionsList.isNotEmpty)
                  IconButton(
                    icon: Semantics(
                      label: currentCaptions == null
                          ? t(context)!.enableClosedCaptions
                          : t(context)!.disableClosedCaptions,
                      child: SvgPicture.asset(
                        currentCaptions == null
                            ? 'assets/icons/closed_caption_outlined.svg'
                            : 'assets/icons/closed_caption.svg',
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    onPressed: () {
                      showControlsNotifier.showTemporarily();
                      if (currentCaptions == null) {
                        Captions? captions;
                        try {
                          captions = captionsList.firstWhere(
                            (caption) =>
                                caption.language.id ==
                                ref.read(myLocaleProvider).languageCode,
                          );
                        } catch (e) {
                          captions = null;
                        }
                        if (captions != null) {
                          ref
                              .read(currentCaptionsProvider.notifier)
                              .update((_) => captions);
                          widget.videoPlayerController.setClosedCaptionFile(
                            _loadCaptions(captions),
                          );
                        } else {
                          showControlsNotifier.showPermanently();
                          _showCaptionsModal(context);
                        }
                      } else {
                        ref
                            .read(currentCaptionsProvider.notifier)
                            .update((_) => null);
                        widget.videoPlayerController.setClosedCaptionFile(null);
                      }
                    },
                  ),
                IconButton(
                  icon: Icon(
                    LucideIcons.settings,
                    color: Colors.white,
                    semanticLabel: t(context)!.videoSettings,
                  ),
                  onPressed: () {
                    showControlsNotifier.showPermanently();
                    _showSettingsModal(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ref.watch(dragPositionProvider) == null
              ? widget.isLive
                    ? Row(
                        children: [
                          Center(
                            child: Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            t(context)!.live.toUpperCase(),
                            style: Theme.of(context).textTheme.labelMedium!
                                .copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                          ),
                        ],
                      )
                    : DurationDisplay(controller: widget.videoPlayerController)
              : const SizedBox.shrink(),
          IconButton(
            icon: Icon(
              widget.isFullScreen
                  ? LucideIcons.minimize2
                  : LucideIcons.maximize2,
              color: Colors.white,
              semanticLabel: widget.isFullScreen
                  ? t(context)!.exitFullScreen
                  : t(context)!.enterFullScreen,
            ),
            onPressed: () {
              final videoController = ref.read(myVideoPlayerControllerProvider);
              if (widget.isFullScreen) {
                ref
                    .read(isFullScreenProvider.notifier)
                    .update((state) => false);

                SystemChrome.setPreferredOrientations([
                  DeviceOrientation.portraitUp,
                ]);
                SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
              } else {
                if (videoController != null) {
                  SystemChrome.setEnabledSystemUIMode(
                    SystemUiMode.immersiveSticky,
                  );
                  if (videoController.value.aspectRatio < 1.0) {
                    ref
                        .read(isFullScreenProvider.notifier)
                        .update((state) => true);
                  } else {
                    SystemChrome.setPreferredOrientations([
                      DeviceOrientation.landscapeLeft,
                      DeviceOrientation.landscapeRight,
                    ]);
                  }
                }
              }
            },
          ),
        ],
      ),
    );
  }

  void _showSettingsModal(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    Completer<bool> showTemporarilyControlsOnDismiss = Completer<bool>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) {
              return;
            }
            showTemporarilyControlsOnDismiss.complete(true);
            Navigator.pop(context);
          },
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isLive == false)
                  ListTile(
                    leading: const Icon(LucideIcons.playCircle),
                    title: Text(t(context)!.speed),
                    trailing: Text(
                      _playbackSpeed == 1.0 ? 'Normal' : '${_playbackSpeed}x',
                      style: textTheme.displayMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      showTemporarilyControlsOnDismiss.complete(false);
                      _showPlaybackSpeedModal(context);
                    },
                  ),
                // ListTile(
                //   leading: const Icon(LucideIcons.video),
                //   title: Text('Quality'),
                //   trailing: ref.watch(currentVideoResolutionsProvider).isEmpty
                //       ? const CircularProgressIndicator()
                //       : Text(
                //           ref
                //               .watch(selectectResolutionProvider)
                //               .localizedString(context),
                //           style: textTheme.displayMedium,
                //         ),
                //   onTap: () {
                //     Navigator.pop(context);
                //     showTemporarilyControlsOnDismiss.complete(false);
                //     _showResolutionSelectorModal(context);
                //   },
                // ),
                if (mounted &&
                    ref.watch(currentCaptionsListProvider).isNotEmpty)
                  ListTile(
                    leading: const Icon(LucideIcons.playCircle),
                    title: Text(t(context)!.subtitlesCc),
                    trailing: Text(
                      ref.watch(currentCaptionsProvider) == null
                          ? 'Off'
                          : ref
                                    .watch(currentCaptionsProvider)!
                                    .language
                                    .label ??
                                '',
                      style: textTheme.displayMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      showTemporarilyControlsOnDismiss.complete(false);
                      _showCaptionsModal(context);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    ).whenComplete(() async {
      bool shouldShowTemp = await showTemporarilyControlsOnDismiss.future;
      if (shouldShowTemp && context.mounted) {
        ref.read(showControlsProvider.notifier).showTemporarily();
      }
    });
  }

  void _showPlaybackSpeedModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  t(context)!.selectPlaybackSpeed,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ..._playbackSpeeds.map((speed) {
                  return ListTile(
                    title: Text(
                      speed == 1.0 ? t(context)!.normal : '${speed}x',
                    ),
                    trailing: _playbackSpeed == speed
                        ? const Icon(LucideIcons.check)
                        : null,
                    onTap: () {
                      widget.videoPlayerController.setPlaybackSpeed(speed);
                      setState(() {
                        _playbackSpeed = speed;
                      });
                      Navigator.pop(context);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    ).whenComplete(() {
      ref.read(showControlsProvider.notifier).showTemporarily();
    });
  }

  void _showResolutionSelectorModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select video quality',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ...ref.watch(currentVideoResolutionsProvider).entries.map((
                  entry,
                ) {
                  final resolution = entry.key;
                  final url = entry.value;
                  return ListTile(
                    title: Text(resolution.localizedString(context)),
                    trailing:
                        ref.watch(selectectResolutionProvider) == resolution
                        ? const Icon(LucideIcons.check)
                        : null,
                    onTap: () {
                      ref
                          .read(myVideoPlayerControllerProvider.notifier)
                          .changeResolution(resolution, url);
                      Navigator.pop(context);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    ).whenComplete(() {
      ref.read(showControlsProvider.notifier).showTemporarily();
    });
  }

  void _showCaptionsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              const Text(
                'Select language',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ListTile(
                title: Text(t(context)!.off),
                trailing: ref.watch(currentCaptionsProvider) == null
                    ? const Icon(LucideIcons.check)
                    : null,
                onTap: () {
                  ref
                      .read(currentCaptionsProvider.notifier)
                      .update((_) => null);
                  widget.videoPlayerController.setClosedCaptionFile(null);
                  Navigator.pop(context);
                },
              ),
              ...ref.watch(currentCaptionsListProvider).map((captions) {
                return ListTile(
                  title: Text(captions.language.label ?? ''),
                  trailing:
                      ref.watch(currentCaptionsProvider)?.language.id ==
                          captions.language.id
                      ? const Icon(LucideIcons.check)
                      : null,
                  onTap: () {
                    ref
                        .read(currentCaptionsProvider.notifier)
                        .update((_) => captions);
                    widget.videoPlayerController.setClosedCaptionFile(
                      _loadCaptions(captions),
                    );
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    ).whenComplete(() {
      if (context.mounted) {
        ref.read(showControlsProvider.notifier).showTemporarily();
      }
    });
  }

  Future<ClosedCaptionFile> _loadCaptions(Captions captions) async {
    final path = captions.fileUrl ?? captions.captionPath;
    if (path == null) {
      throw Exception('No caption path provided');
    }
    final String url = buildUri(
      ref.read(currentPlatformNonNullableProvider).host,
      path,
    ).toString();

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final String fileContents = response.body;
      return WebVTTCaptionFile(fileContents);
    } else {
      throw Exception('Failed to load captions');
    }
  }
}
