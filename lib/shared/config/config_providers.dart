import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/config/config_datasource.dart';
import 'package:peertube/shared/config/config_models.dart';
import 'package:peertube/shared/config/config_service.dart';
import 'package:peertube/shared/current_platform/current_platform_providers.dart';
import 'package:peertube/shared/network/network_providers.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'config_providers.g.dart';

@Riverpod(keepAlive: true)
ConfigDatasource configDatasource(Ref ref) =>
    ConfigDatasource(httpClient: ref.watch(httpClientProvider));

@Riverpod(keepAlive: true)
Future<ConfigServer> configServer(Ref ref, {required String host}) async =>
    ref.read(configDatasourceProvider).config(host);

@Riverpod(keepAlive: true)
Future<ConfigServer?> currentConfigServer(Ref ref) async {
  final asyncAccount = ref.watch(currentConnectedAccountProvider.future);
  final currentPlatform = ref.watch(currentPlatformProvider);
  final account = await asyncAccount;
  String host;
  if (account.isLocal) {
    if (currentPlatform == null) {
      return null;
    }
    host = currentPlatform.host;
  } else {
    host = account.host;
  }
  return await ref.read(configDatasourceProvider).config(host);
}

@Riverpod(keepAlive: true)
ConfigService configService(Ref ref) =>
    ConfigService(config: ref.watch(configDatasourceProvider));

@riverpod
Future<Map<String, dynamic>?> serverTranslations(
  Ref ref, {
  required String locale,
}) async {
  final asyncAccount = ref.watch(currentConnectedAccountProvider.future);
  final currentPlatform = ref.watch(currentPlatformProvider);
  final account = await asyncAccount;
  String host;
  if (account.isLocal) {
    if (currentPlatform == null) {
      return null;
    }
    host = currentPlatform.host;
  } else {
    host = account.host;
  }

  final response = await ref
      .watch(httpClientProvider)
      .get(buildUri(host, '/client/locales/$locale/server.json').toString());

  if (response.statusCode != 200) {
    throw Exception('Error fetching server translations');
  }

  return response.data;
}
