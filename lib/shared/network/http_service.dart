import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:peertube/shared/config/config_models.dart';

class HttpService {
  final Dio peertubeClient;
  final Connectivity connectivity;
  final Future<ConfigServer?> asyncConfig;

  HttpService({
    required this.peertubeClient,
    required this.connectivity,
    required this.asyncConfig,
  });

  Future<Response> get({
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    int? expectedStatusCode,
  }) async => _request(
    method: 'GET',
    path: path,
    queryParameters: queryParameters,
    headers: headers,
    expectedStatusCode: expectedStatusCode,
  );

  Future<Response> post({
    required String path,
    dynamic body,
    Map<String, dynamic>? headers,
    int? expectedStatusCode,
  }) async => _request(
    method: 'POST',
    path: path,
    body: body,
    headers: headers,
    expectedStatusCode: expectedStatusCode,
  );

  Future<Response> put({
    required String path,
    Map<String, dynamic>? queryParameters,
    dynamic body,
    Map<String, dynamic>? headers,
    int? expectedStatusCode,
  }) async => _request(
    method: 'PUT',
    queryParameters: queryParameters,
    path: path,
    body: body,
    headers: headers,
    expectedStatusCode: expectedStatusCode,
  );

  Future<Response> delete({
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    int? expectedStatusCode,
  }) async => _request(
    method: 'DELETE',
    path: path,
    queryParameters: queryParameters,
    headers: headers,
    expectedStatusCode: expectedStatusCode,
  );

  Future<Response> _request({
    required String method,
    required String path,
    Map<String, dynamic>? queryParameters,
    dynamic body,
    Map<String, dynamic>? headers,
    int? expectedStatusCode,
  }) async => await peertubeClient.request(
    path,
    options: Options(
      method: method,
      headers: headers,
      validateStatus: (status) =>
          status == (expectedStatusCode ?? HttpStatus.ok),
    ),
    queryParameters: queryParameters,
    data: body,
  );
}
