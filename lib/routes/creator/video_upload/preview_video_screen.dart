import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/video/manage/video_manage_providers.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

class PreviewVideoScreen extends ConsumerStatefulWidget {
  const PreviewVideoScreen({super.key});

  @override
  ConsumerState<PreviewVideoScreen> createState() => _PreviewVideoScreenState();
}

class _PreviewVideoScreenState extends ConsumerState<PreviewVideoScreen> {
  VideoPlayerController? _controller;
  bool _isInitializing = false;
  File? _currentFile;
  String? _errorMessage;
  bool _isMuted = false;

  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _currentFile = ref.read(currentVideoFileToUploadProvider);
    _setupControllerIfNeeded(_currentFile);
  }

  Future<void> _setupControllerIfNeeded(File? file) async {
    if (_controller != null) {
      _controller!.removeListener(_onControllerUpdated);
      await _controller!.pause();
      await _controller!.dispose();
      _controller = null;
    }

    if (file == null) {
      if (mounted) {
        setState(() {
          _currentFile = null;
          _isInitializing = false;
          _errorMessage = t(context)!.noVideoSelected;
        });
      }
      return;
    }

    final fileExists = await file.exists();
    if (!fileExists) {
      if (mounted) {
        setState(() {
          _currentFile = null;
          _isInitializing = false;
          _errorMessage = t(context)!.theVideoFileNoLongerExists;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _isInitializing = true;
        _currentFile = file;
        _position = Duration.zero;
        _errorMessage = null;
      });
    }

    final controller = VideoPlayerController.file(File(file.path));
    _controller = controller;

    try {
      await controller.initialize().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw TimeoutException(
            'The video is taking too long to load. Please try again.',
          );
        },
      );

      if (!mounted) {
        await controller.dispose();
        return;
      }

      controller.setLooping(true);
      controller.setVolume(_isMuted ? 0.0 : 1.0);
      controller.addListener(_onControllerUpdated);
      await controller.pause();

      if (mounted) {
        setState(() {
          _isInitializing = false;
          _errorMessage = null;
        });
      }
    } catch (e) {
      String errorMsg;

      if (e is TimeoutException) {
        errorMsg = e.message ?? 'Timeout while loading the video';
      } else {
        errorMsg =
            'Unable to play this video. The format may not be supported.';
      }

      if (mounted) {
        setState(() {
          _isInitializing = false;
          _controller = null;
          _errorMessage = errorMsg;
        });

        CustomSnackbar.show(context, message: errorMsg, isSuccess: false);
      }
      rethrow;
    }
  }

  void _onControllerUpdated() {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    final newPos = c.value.position;

    if ((newPos - _position).inMilliseconds.abs() > 200) {
      _position = newPos;
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_onControllerUpdated);
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    if (c.value.isPlaying) {
      c.pause();
    } else {
      c.play();
    }
    setState(() {});
  }

  void _toggleMute() {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    setState(() {
      _isMuted = !_isMuted;
      c.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (_errorMessage != null) {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              _setupControllerIfNeeded(_currentFile);
            },
            icon: const Icon(Icons.refresh),
            label: Text(t(context)!.retry),
          ),
        ],
      );
    } else if (_currentFile == null) {
      content = Text(t(context)!.noVideoSelected);
    } else if (_isInitializing ||
        _controller == null ||
        !_controller!.value.isInitialized) {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(
            t(context)!.loadingVideo,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      );
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : MediaQuery.of(context).size.width;

          final maxBoxWidth = availableWidth;
          final maxBoxHeight = maxBoxWidth * 9 / 16;

          double aspect = _controller!.value.aspectRatio;
          if (aspect <= 0) aspect = 16 / 9;

          double playerWidth = maxBoxWidth;
          double playerHeight = playerWidth / aspect;

          if (playerHeight > maxBoxHeight) {
            playerHeight = maxBoxHeight;
            playerWidth = playerHeight * aspect;
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: playerWidth,
                  height: playerHeight,
                  color: Colors.black,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: playerWidth,
                        height: playerHeight,
                        child: AspectRatio(
                          aspectRatio: aspect,
                          child: VideoPlayer(_controller!),
                        ),
                      ),
                      GestureDetector(
                        onTap: _togglePlayPause,
                        child: Icon(
                          _controller!.value.isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_filled,
                          size: 64,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: IconButton(
                          onPressed: _toggleMute,
                          icon: Icon(
                            _isMuted ? Icons.volume_off : Icons.volume_up,
                            color: Colors.white.withValues(alpha: 0.9),
                            size: 28,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              VideoProgressIndicator(
                _controller!,
                allowScrubbing: true,
                colors: VideoProgressColors(
                  playedColor: orange500,
                  bufferedColor: beige600,
                  backgroundColor: brown300,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatDuration(_controller!.value.position)),
                  Text(formatDuration(_controller!.value.duration)),
                ],
              ),
            ],
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.newVideo)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              t(context)!.preview,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Center(child: content),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                t(context)!.unvailableStudioDescription,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      floatingActionButton:
          (_controller != null && _controller!.value.isInitialized)
          ? FloatingActionButton.extended(
              onPressed: () {
                GoRouter.of(context).pushReplacement(
                  '/creator/videos/create/publish/channel-selection',
                );
              },
              label: Text(t(context)!.next),
            )
          : null,
    );
  }
}
