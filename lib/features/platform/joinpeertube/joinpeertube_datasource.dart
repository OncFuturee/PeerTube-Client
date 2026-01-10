import 'dart:io';

import 'package:dio/dio.dart';

import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/shared/shared.dart';

class JoinpeertubeDatasource {
  final Dio httpClient;
  final SharedUtility sharedUtility;

  JoinpeertubeDatasource({
    required this.httpClient,
    required this.sharedUtility,
  });

  Future<List<PlatformJPT>> listPlatforms(PlatformParams queryParams) async {
    try {
      final url = buildUri(
        sharedUtility.platformIndexHost,
        '/api/v1/instances',
      );
      final response = await httpClient.get(
        url.toString(),
        queryParameters: queryParams.toJson(),
      );

      if (response.statusCode == HttpStatus.ok) {
        List<dynamic> platformList = response.data['data'];
        return platformList
            .map((platform) => PlatformJPT.fromJson(platform))
            .toList();
      } else {
        throw Exception(response.data['error']);
      }
    } catch (e) {
      throw Exception('An error has occurred: $e');
    }
  }

  Future<PlatformJPT?> getPlatform(String host) async {
    try {
      final url = buildUri(
        sharedUtility.platformIndexHost,
        '/api/v1/instances',
      );
      final response = await httpClient.get(
        url.toString(),
        queryParameters: PlatformParams(search: host).toJson(),
      );

      if (response.statusCode == HttpStatus.ok) {
        List<dynamic> platformList = response.data['data'];
        final platformData = platformList.firstOrNull;
        if (platformData == null) {
          return null;
        }
        return PlatformJPT.fromJson(platformData);
      } else {
        throw Exception(response.data['error']);
      }
    } catch (e) {
      throw Exception('An error has occurred: $e');
    }
  }
}
