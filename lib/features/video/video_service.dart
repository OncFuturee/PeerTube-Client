import 'package:peertube/features/video/video_datasource.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/routes/utils/session_manager.dart';
import 'package:peertube/shared/shared.dart';

class VideoService {
  final VideoDatasource videoDatasource;
  final UserPreferencesService userPreferencesService;

  VideoService({
    required this.videoDatasource,
    required this.userPreferencesService,
  });

  Future<List<Video>> getRecentVideos(
    int pageKey,
    int pageSize, {
    required VideoParams params,
  }) => videoDatasource.fetchVideos(
    VideoDatasource.videoPath,
    commonParams: params.copyWith(
      start: pageKey,
      count: pageSize,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<List<Video>> getLocalVideos(
    int pageKey,
    int pageSize, {
    required VideoParams params,
  }) => videoDatasource.fetchVideos(
    VideoDatasource.videoPath,
    commonParams: params.copyWith(
      start: pageKey,
      count: pageSize,
      isLocal: true,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<List<Video>> getLiveVideos(
    int pageKey,
    int pageSize, {
    required VideoParams params,
  }) => videoDatasource.fetchVideos(
    VideoDatasource.videoPath,
    commonParams: params.copyWith(
      start: pageKey,
      count: pageSize,
      isLive: true,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<List<Video>> getNonLiveVideos(
    int pageKey,
    int pageSize, {
    required VideoParams params,
  }) => videoDatasource.fetchVideos(
    VideoDatasource.videoPath,
    commonParams: params.copyWith(
      start: pageKey,
      count: pageSize,
      isLive: false,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<List<Video>> getTrendingVideos(
    int pageKey,
    int pageSize, {
    required VideoParams params,
  }) => videoDatasource.fetchVideos(
    VideoDatasource.videoPath,
    commonParams: params.copyWith(
      start: pageKey,
      count: pageSize,
      sort: VideoSortCriteria.trendingDesc,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<List<Video>> getVideoChannelVideos(
    String channelHandle,
    int pageKey,
    int pageSize,
  ) async {
    return await videoDatasource.fetchVideos(
      '/video-channels/$channelHandle/videos',
      commonParams: VideoParams(
        start: pageKey,
        count: pageSize,
        nsfw: NsfwFilter.hide,
      ),
    );
  }

  Future<List<Video>> getAccountVideos(
    String name,
    int pageKey,
    int pageSize,
  ) async => await videoDatasource.fetchVideos(
    '/accounts/$name/videos',
    commonParams: VideoParams(
      start: pageKey,
      count: pageSize,
      nsfw: NsfwFilter.hide,
    ),
  );

  Future<void> notifyUserIsWatching({
    required String videoUuid,
    required int currentTime,
  }) async => await videoDatasource.notifyUserIsWatching(
    videoUuid: videoUuid,
    currentTime: currentTime,
    sessionId: SessionManager().sessionId,
  );

  Future<void> notifyUserIsSeeking({
    required String videoUuid,
    required int currentTime,
  }) async => await videoDatasource.notifyUserIsWatching(
    videoUuid: videoUuid,
    currentTime: currentTime,
    sessionId: SessionManager().sessionId,
    viewEvent: 'seek',
  );
}
