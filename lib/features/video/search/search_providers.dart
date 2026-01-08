import 'package:peertube/features/video/search/search_datasource.dart';
import 'package:peertube/features/video/search/search_service.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_providers.g.dart';

@Riverpod(keepAlive: true)
SearchDatasource searchDatasource(Ref ref) =>
    SearchDatasource(httpService: ref.watch(httpServiceProvider));

@Riverpod(keepAlive: true)
SearchService searchService(Ref ref) => SearchService(
  searchDatasource: ref.watch(searchDatasourceProvider),
  sharedUtility: ref.watch(sharedUtilityProvider),
);
