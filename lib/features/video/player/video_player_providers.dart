import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/player/controls_providers.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/features/video/video_resolution_enum.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:video_player/video_player.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

part 'video_player_providers.g.dart';

@Riverpod(keepAlive: true)
class MyVideoPlayerController extends _$MyVideoPlayerController {
  VideoDetails? _currentVideo;
  Timer? _watchingTimer;

  @override
  Raw<VideoPlayerController?> build() => null;

  Future<void> clear() async {
    if (await WakelockPlus.enabled) {
      await WakelockPlus.disable();
    }
    if (state != null) {
      _watchingTimer?.cancel();
      _watchingTimer = null;

      await state!.dispose();
      state = null;
    }
  }

  Future<void> initializePlayerWithDownloadEntry(
    DownloadEntry entry,
    int? endTime,
  ) async {
    if (state != null) {
      await clear();
    }

    final videoPlayerController = VideoPlayerController.file(
      File(entry.filePath),
      videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: true),
    );
    await videoPlayerController.initialize();

    state = videoPlayerController;
  }

  Future<void> initializePlayerWithVideo({
    required VideoDetails video,
    File? file,
    int? endTime,
  }) async {
    if (state != null) {
      await clear();
    }
    _currentVideo = video;
    String videoUrl = '';

    if (video.streamingPlaylists.isNotEmpty) {
      videoUrl = video.streamingPlaylists[0].playlistUrl.toString();
    } else if (video.files.isNotEmpty) {
      videoUrl = video.files[0].fileUrl.toString();
    }

    // final resolutions = await _parseMasterPlaylist(
    //   uri: Uri.parse(videoUrl),
    //   aspectRatio: video.aspectRatio ?? 1.0,
    // );

    // ref.read(currentVideoResolutionsProvider.notifier).set(resolutions);

    final headers = await ref
        .read(authenticationInterceptorProvider)
        .getHeaders(url: videoUrl);

    final videoPlayerController = file != null
        ? VideoPlayerController.file(
            file,
            videoPlayerOptions: VideoPlayerOptions(
              allowBackgroundPlayback: true,
            ),
          )
        : VideoPlayerController.networkUrl(
            Uri.parse(videoUrl),
            videoPlayerOptions: VideoPlayerOptions(
              allowBackgroundPlayback: true,
            ),
            httpHeaders: headers,
          );
    await videoPlayerController.initialize();

    final account = await ref.read(currentConnectedAccountProvider.future);
    final host = await ref.read(networkServiceProvider).getHost();
    final config = await ref.read(configServerProvider(host: host).future);
    final watchingInterval = Duration(
      milliseconds: account.isLocal
          ? config.views.videos.watchingInterval.anonymous
          : config.views.videos.watchingInterval.users,
    );

    videoPlayerController.addListener(() async {
      if (videoPlayerController.value.isPlaying) {
        final currentPosition = videoPlayerController.value.position.inSeconds;
        final totalDuration = videoPlayerController.value.duration.inSeconds;

        if (endTime != null && currentPosition >= endTime) {
          await pause();
          if (ref.read(myPlaylistStateProvider).hasNext) {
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
          }
        }
        if (!video.isLive &&
            totalDuration != 0 &&
            currentPosition >= totalDuration) {
          _watchingTimer?.cancel();
          _watchingTimer = null;
          if (await WakelockPlus.enabled) {
            await WakelockPlus.disable();
          }
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
          SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
          ref.read(isFullScreenProvider.notifier).update((state) => false);
          ref.read(showControlsProvider.notifier).showPermanently();
          ref
              .read(videoServiceProvider)
              .notifyUserIsWatching(
                videoUuid: video.uuid,
                currentTime: totalDuration,
              );
        } else {
          if (!(await WakelockPlus.enabled)) {
            await WakelockPlus.enable();
          }
          _watchingTimer ??= Timer.periodic(watchingInterval, (timer) {
            ref
                .read(videoServiceProvider)
                .notifyUserIsWatching(
                  videoUuid: video.uuid,
                  currentTime: videoPlayerController.value.position.inSeconds,
                );
          });
        }
      } else {
        _watchingTimer?.cancel();
        _watchingTimer = null;
        if (await WakelockPlus.enabled) await WakelockPlus.disable();
      }
    });

    state = videoPlayerController;
  }

  Future<Map<VideoResolution, Uri>> _parseMasterPlaylist({
    required Uri uri,
    required double aspectRatio,
  }) async {
    final Response response = await ref
        .watch(peertubeClientProvider)
        .get(uri.toString());
    if (response.statusCode == 200) {
      final lines = response.data.split('\n');
      final Map<VideoResolution, Uri> resolutions = {VideoResolution.auto: uri};
      String? currentResolution;
      final baseUri = uri;

      for (int i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.startsWith('#EXT-X-STREAM-INF:')) {
          final resolutionMatch = RegExp(
            r'RESOLUTION=(\d+)x(\d+)',
          ).firstMatch(line);
          if (resolutionMatch != null) {
            final width = int.tryParse(resolutionMatch.group(1)!);
            final height = int.tryParse(resolutionMatch.group(2)!);
            if (height != null) {
              currentResolution = '${aspectRatio >= 1 ? height : width}p';
            }
          }
        } else if (line.startsWith('#EXT-X-MEDIA:') &&
            line.contains('TYPE=AUDIO')) {
          final uriMatch = RegExp(r'URI="([^"]+)"').firstMatch(line);
          if (uriMatch != null) {
            final audioUri = baseUri.resolve(uriMatch.group(1)!);
            resolutions[VideoResolution.noVideo] = audioUri;
          }
        } else if (line.trim().isNotEmpty &&
            !line.startsWith('#') &&
            currentResolution != null) {
          final playlistUrl = baseUri.resolve(line.trim());
          resolutions[VideoResolutionExtension.fromString(currentResolution)] =
              playlistUrl;
          currentResolution = null;
        }
      }
      return resolutions;
    }
    return {};
  }

  Future<void> play({bool wasSeeking = false}) async {
    if (state != null) {
      await state!.play();
      if (state != null && _currentVideo != null) {
        wasSeeking
            ? ref
                  .read(videoServiceProvider)
                  .notifyUserIsSeeking(
                    videoUuid: _currentVideo!.uuid,
                    currentTime: state!.value.position.inSeconds,
                  )
            : ref
                  .read(videoServiceProvider)
                  .notifyUserIsWatching(
                    videoUuid: _currentVideo!.uuid,
                    currentTime: state!.value.position.inSeconds,
                  );
      }
    }
  }

  Future<void> pause() async {
    if (state != null) {
      await state!.pause();
    }
  }

  Future<void> seekTo(Duration position, {bool notifyWatching = true}) async {
    if (state != null) {
      final currentPos = state!.value.position;
      await state!.seekTo(position);

      final difference = (position - currentPos).abs();
      if (state != null &&
          difference > const Duration(seconds: 3) &&
          notifyWatching) {
        while (state?.value.isBuffering ?? false) {
          await Future.delayed(const Duration(milliseconds: 100));
        }
        if ((state?.value.isPlaying ?? false) && _currentVideo != null) {
          ref
              .read(videoServiceProvider)
              .notifyUserIsSeeking(
                videoUuid: _currentVideo!.uuid,
                currentTime: state!.value.position.inSeconds,
              );
        }
      }
    }
  }

  Future<void> setPlaybackSpeed(double speed) async {
    if (state != null) {
      await state!.setPlaybackSpeed(speed);
    }
  }

  Future<void> changeResolution(VideoResolution resolution, Uri url) async {
    Duration? currentPosition;
    bool wasPlaying = false;
    if (state != null) {
      currentPosition = state!.value.position;
      wasPlaying = state!.value.isPlaying;
      await state!.dispose();
      state = null;
    }
    // Get headers if needed
    final headers = await ref
        .read(authenticationInterceptorProvider)
        .getHeaders(url: url.toString());
    // Create new controller
    final videoPlayerController = VideoPlayerController.networkUrl(
      url,
      videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: true),
      httpHeaders: headers,
    );
    await videoPlayerController.initialize();

    final video = ref.read(selectedVideoDetailsProvider);

    if (video == null) {
      throw Exception('No video selected');
    }

    final account = await ref.read(currentConnectedAccountProvider.future);
    final host = await ref.read(networkServiceProvider).getHost();
    final config = await ref.read(configServerProvider(host: host).future);
    final watchingInterval = Duration(
      milliseconds: account.isLocal
          ? config.views.videos.watchingInterval.anonymous
          : config.views.videos.watchingInterval.users,
    );
    videoPlayerController.addListener(() async {
      if (videoPlayerController.value.isPlaying) {
        final currentPosition = videoPlayerController.value.position.inSeconds;
        final totalDuration = videoPlayerController.value.duration.inSeconds;
        if (!video.isLive &&
            totalDuration != 0 &&
            currentPosition >= totalDuration) {
          _watchingTimer?.cancel();
          _watchingTimer = null;
          if (await WakelockPlus.enabled) {
            await WakelockPlus.disable();
          }
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
          SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
          ref.read(isFullScreenProvider.notifier).update((state) => false);
          ref.read(showControlsProvider.notifier).showPermanently();
          ref
              .read(videoServiceProvider)
              .notifyUserIsWatching(
                videoUuid: video.uuid,
                currentTime: totalDuration,
              );
        } else {
          _watchingTimer ??= Timer.periodic(watchingInterval, (timer) {
            ref
                .read(videoServiceProvider)
                .notifyUserIsWatching(
                  videoUuid: video.uuid,
                  currentTime: videoPlayerController.value.position.inSeconds,
                );
          });
        }
      } else {
        _watchingTimer?.cancel();
        _watchingTimer = null;
      }
    });

    if (currentPosition != null) {
      await videoPlayerController.seekTo(currentPosition);
    }

    if (wasPlaying) {
      await videoPlayerController.play();
    } else {
      await videoPlayerController.pause();
    }

    ref.read(selectectResolutionProvider.notifier).set(resolution);
    state = videoPlayerController;
  }
}

@Riverpod(keepAlive: true)
class DragPosition extends _$DragPosition {
  @override
  double? build() => null;

  void set(double? value) => state = value;
  double? update(double? Function(double? state) cb) => state = cb(state);
}

@Riverpod(keepAlive: true)
class SelectectResolution extends _$SelectectResolution {
  @override
  VideoResolution build() => VideoResolution.auto;

  void set(VideoResolution value) => state = value;
  VideoResolution update(VideoResolution Function(VideoResolution state) cb) =>
      state = cb(state);
}

@Riverpod(keepAlive: true)
class CurrentVideoResolutions extends _$CurrentVideoResolutions {
  @override
  Map<VideoResolution, Uri> build() => {};
  void set(Map<VideoResolution, Uri> value) => state = value;
  Map<VideoResolution, Uri> update(
    Map<VideoResolution, Uri> Function(Map<VideoResolution, Uri> state) cb,
  ) => state = cb(state);
}

@Riverpod(keepAlive: true)
class IsFullScreen extends _$IsFullScreen {
  @override
  bool build() => false;

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}
