import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:peertube/shared/environment/environment.dart';

Future<Map<String, String>> getBasicHeaders({
  Map<String, dynamic>? headers,
}) async {
  final packageInfo = await PackageInfo.fromPlatform();
  final appName = packageInfo.appName.toLowerCase().replaceAll(' ', '-');
  final version = packageInfo.version;
  final String userAgent =
      '$appName-${Environment.instance.buildType.toShortString()}/$version';

  final Map<String, String> baseHeaders = {
    HttpHeaders.userAgentHeader: userAgent,
    HttpHeaders.contentTypeHeader: Headers.jsonContentType,
  };

  if (headers != null) {
    headers.forEach((key, value) {
      baseHeaders[key] = value.toString();
    });
  }

  return baseHeaders;
}

Uri buildUri(
  String host, [
  String path = '',
  Map<String, dynamic>? queryParameters,
]) {
  if (kDebugMode) {
    final h = host.trim();
    final hostWithout443 = h.endsWith(':443')
        ? h.substring(0, h.length - 4)
        : h;
    if (Environment.instance.localPlatformHost == hostWithout443) {
      return Uri.http(hostWithout443, path, queryParameters);
    }
  }
  return Uri.https(host, path, queryParameters);
}
