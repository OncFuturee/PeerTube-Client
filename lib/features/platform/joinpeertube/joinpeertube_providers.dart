import 'package:peertube/features/platform/joinpeertube/joinpeertube_datasource.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'joinpeertube_providers.g.dart';

@riverpod
JoinpeertubeDatasource joinpeertubeDatasource(Ref ref) =>
    JoinpeertubeDatasource(
      httpClient: ref.watch(httpClientProvider),
      sharedUtility: ref.watch(sharedUtilityProvider),
    );

@riverpod
Future<BasePlatform> platform(Ref ref, String host) async {
  try {
    final config = await ref.read(configServerProvider(host: host).future);
    return BasePlatform.fromConfigInstance(config.instance);
  } catch (_) {
    final platform = await ref
        .read(joinpeertubeDatasourceProvider)
        .getPlatform(host);
    if (platform != null) {
      return BasePlatform.fromPlatformJPT(platform);
    }
    rethrow;
  }
}
