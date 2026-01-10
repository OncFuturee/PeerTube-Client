import 'dart:io';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/captions/captions.dart';
import 'package:peertube/features/video/chapters/chapters.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';
import 'package:peertube/features/video/player/player.dart';
import 'package:peertube/features/video/search/search.dart';
import 'package:peertube/features/video/storyboards/storyboards.dart';
import 'package:peertube/features/video/video_datasource.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/features/video/video_service.dart';
import 'package:peertube/routes/settings/settings.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_providers.g.dart';

@Riverpod(keepAlive: true)
VideoDatasource videoDatasource(Ref ref) => VideoDatasource(
  network: ref.watch(networkServiceProvider),
  httpService: ref.watch(httpServiceProvider),
);

@Riverpod(keepAlive: true)
VideoService videoService(Ref ref) => VideoService(
  videoDatasource: ref.watch(videoDatasourceProvider),
  userPreferencesService: ref.watch(userPreferencesServiceProvider),
);

@Riverpod(keepAlive: true)
class SelectedVideo extends _$SelectedVideo {
  @override
  Video? build() => null;

  @override
  set state(Video? newState) => super.state = newState;

  Video? update(Video? Function(Video? state) cb) => state = cb(state);
}

class NoDataException implements Exception {
  final String message;
  NoDataException([this.message = 'No data has been loaded yet']);

  @override
  String toString() => 'NoDataException: $message';
}

@Riverpod(keepAlive: true)
class SelectedVideoDetails extends _$SelectedVideoDetails {
  @override
  VideoDetails? build() {
    return null;
  }

  Future<void> loadSelectedVideo({
    required String videoUuid,
    Uri? url,
    int? startTime,
    int? endTime,
  }) async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    if (url != null &&
        !account.isLocal &&
        url.host != account.host &&
        url.authority != account.host) {
      final result = await ref
          .read(searchServiceProvider)
          .searchWithUri(account: account, uri: url);
      if (result == null) throw Exception('Cannot find the video');
    }

    final videoPlayerController = ref.read(myVideoPlayerControllerProvider);
    if (videoPlayerController != null && account.isLocal) {
      await _updateLocalHistory(videoPlayerController.value.position.inSeconds);
      await ref.read(myVideoPlayerControllerProvider.notifier).clear();
    }
    if (ref.read(selectedDownloadEntryProvider).hasValue) {
      ref.read(selectedDownloadEntryProvider.notifier).clear();
    }

    final videoDetails = await ref
        .read(videoDatasourceProvider)
        .fetchVideo(videoUuid);

    await _initializeElements(videoDetails, startTime, endTime);

    ref
        .read(isMiniPlayerVisibleProvider.notifier)
        .update((_) => MiniPlayerState.video);

    state = videoDetails;
  }

  Future<void> clear() async {
    final videoPlayerController = ref.read(myVideoPlayerControllerProvider);
    if (videoPlayerController != null) {
      final account = await ref.read(currentConnectedAccountProvider.future);
      if (account.isLocal) {
        await _updateLocalHistory(
          videoPlayerController.value.position.inSeconds,
        );
      }
      videoPlayerController.dispose();
    }
    ref.read(myVideoPlayerControllerProvider.notifier).clear();
    ref.invalidate(currentCaptionsListProvider);
    ref.invalidate(currentCaptionsProvider);
    ref.invalidate(currentChapterListProvider);
    ref.invalidate(currentStoryboardProvider);
    ref.invalidate(selectedVideoProvider);

    ref
        .read(isMiniPlayerVisibleProvider.notifier)
        .update((_) => MiniPlayerState.hidden);

    ref.invalidateSelf();
  }

  Future<void> _updateLocalHistory(int position) async {
    if (state is AsyncData<VideoDetails>) {
      await ref
          .read(localHistoryProvider.notifier)
          .updateCurrentPosition(
            (state as AsyncData<VideoDetails>).value.uuid,
            position,
          );
    }
  }

  Future<void> _initializeElements(
    VideoDetails video,
    int? startTime,
    int? endTime,
  ) async {
    final videoPlayerControllerNotifier = ref.read(
      myVideoPlayerControllerProvider.notifier,
    );
    final account = await ref.read(currentConnectedAccountProvider.future);

    final downloadEntry = await ref
        .read(videoDownloadServiceProvider)
        .getDownloadByVideoUuid(video.uuid, account.id!);

    final file = downloadEntry != null && !downloadEntry.audioOnly
        ? File(downloadEntry.filePath)
        : null;

    await videoPlayerControllerNotifier.initializePlayerWithVideo(
      video: video,
      file: file,
      endTime: endTime,
    );

    if (account.isLocal) {
      final historyElement = await ref
          .read(localAccountServiceProvider)
          .getHistoryElement(videoUuid: video.uuid);
      if (historyElement != null &&
          historyElement.currentPosition <
              (ref
                      .read(myVideoPlayerControllerProvider)
                      ?.value
                      .duration
                      .inSeconds ??
                  0)) {
        if (startTime == null) {
          await videoPlayerControllerNotifier.seekTo(
            Duration(seconds: historyElement.currentPosition),
            notifyWatching: false,
          );
        }
      } else {
        await ref
            .read(localHistoryProvider.notifier)
            .addToHistory(
              video,
              ref.read(currentPlatformNonNullableProvider).host,
              0,
            );
      }
    } else if (video.userHistory?.currentTime != null && startTime == null) {
      await videoPlayerControllerNotifier.seekTo(
        Duration(seconds: video.userHistory!.currentTime!),
        notifyWatching: false,
      );
    }

    if (startTime != null) {
      await videoPlayerControllerNotifier.seekTo(
        Duration(seconds: startTime),
        notifyWatching: false,
      );
    }
    final autoPlayEnabled = account.isLocal
        ? ref.read(localAutoPlayVideoProvider)
        : (await ref.read(userServiceProvider).getMyUser()).autoPlayVideo;

    if (autoPlayEnabled) {
      videoPlayerControllerNotifier.play();
    } else {
      ref.read(showControlsProvider.notifier).showPermanently();
    }

    final captionsList = await ref
        .read(videoCaptionsDatasourceProvider)
        .fetchCaptions(video.uuid)
        .catchError((_) => <Captions>[]);

    ref.read(currentCaptionsListProvider.notifier).update((_) => captionsList);

    final chapters = await ref
        .read(videoDatasourceProvider)
        .fetchChapters(video.uuid)
        .catchError((_) => <Chapter>[]);
    ref.read(currentChapterListProvider.notifier).update((_) => chapters);

    final storyboards = await ref
        .read(videoDatasourceProvider)
        .fetchStoryboards(video.uuid)
        .catchError((_) => <Storyboard>[]);
    ref.read(currentStoryboardProvider.notifier).update((_) => storyboards);
  }
}
