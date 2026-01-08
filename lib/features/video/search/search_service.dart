import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/search/search_datasource.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class SearchService {
  final SearchDatasource searchDatasource;
  final SharedUtility sharedUtility;

  SearchService({required this.searchDatasource, required this.sharedUtility});

  Future<List<Video>> searchOnPlatform({
    required int pageKey,
    required int pageSize,
    required String platformHost,
    required SearchVideosParams params,
    ConfigServer? config,
  }) async {
    return await searchDatasource.searchVideos(
      path: buildUri(platformHost, 'api/v1/search/videos').toString(),
      params: params.copyWith(
        start: pageKey,
        count: pageSize,
        nsfw: NsfwFilter.hide,
        searchTarget: config == null
            ? null
            : config.search.searchIndex.enabled
            ? VideoSearchTarget.searchIndex
            : VideoSearchTarget.local,
      ),
    );
  }

  Future<Video?> searchWithUri({
    required ConnectedAccountSQL account,
    required Uri uri,
  }) async => (await searchDatasource.searchVideos(
    path: account.getApiBaseUrl('/search/videos'),
    params: SearchVideosParams(search: uri.toString()),
  )).firstOrNull;

  Future<List<Video>> searchOnSepia({
    required int pageKey,
    required int pageSize,
    required SearchVideosParams params,
    required List<PlatformHistoryElementSQL> platformHistory,
  }) async {
    var buildTypeString = Environment.instance.buildType;
    final filterTag =
        (buildTypeString == BuildType.playstore ||
            buildTypeString == BuildType.appstore)
        ? buildTypeString.toShortString()
        : null;

    final url = buildUri(
      sharedUtility.searchIndexHost,
      '/api/v1/search/videos',
    );
    return await searchDatasource.searchVideos(
      path: url.toString(),
      params: params.copyWith(
        start: pageKey,
        count: pageSize,
        nsfw: NsfwFilter.hide,
        filterTag: filterTag,
        filterTagAdditionalHosts: platformHistory
            .map((platform) => platform.host)
            .toList(),
      ),
    );
  }
}
