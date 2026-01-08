import 'package:dio/dio.dart';

import 'package:peertube/shared/config/config_models.dart';
import 'package:peertube/shared/current_platform/current_platform_models.dart';
import 'package:peertube/shared/utils/utils.dart';

class ConfigDatasource {
  static const configPath = '/config';
  static const aboutPath = '$configPath/about';

  final Dio httpClient;

  ConfigDatasource({required this.httpClient});

  Future<PlatformAPI> about(String host) async {
    try {
      final Response response = await httpClient.get(
        buildUri(host, 'api/v1$aboutPath').toString(),
      );

      return PlatformAPI.fromJson(response.data['instance']);
    } catch (_) {
      throw PlatformUnreachableException();
    }
  }

  Future<ConfigServer> config(String host) async {
    final Response response = await httpClient.get(
      buildUri(host, 'api/v1$configPath').toString(),
    );

    return ConfigServer.fromJson(response.data);
  }
}

class PlatformUnreachableException implements Exception {
  final String message;

  PlatformUnreachableException([this.message = 'Platform unreachable']);

  @override
  String toString() => 'PlatformUnreachableException: $message';
}
