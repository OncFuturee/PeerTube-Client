import 'dart:io';

import 'package:dio/dio.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/auth/token_api_model.dart';
import 'package:peertube/shared/auth/token_model.dart';
import 'package:peertube/shared/utils/utils.dart';

class AuthDatasource {
  final Dio httpClient;

  AuthDatasource({required this.httpClient});

  Future<Token> requestToken({
    required String username,
    required String password,
    String? otpToken,
    required String host,
  }) async {
    return _requestTokenInternal(
      username: username,
      host: host,
      otpToken: otpToken,
      credentials: {'password': password},
    );
  }

  Future<Token> requestTokenExternalAuth({
    required String username,
    required String externalAuthToken,
    required String host,
  }) async {
    return _requestTokenInternal(
      username: username,
      host: host,
      credentials: {'externalAuthToken': externalAuthToken},
    );
  }

  Future<Token> _requestTokenInternal({
    required String username,
    required String host,
    String? otpToken,
    required Map<String, String> credentials,
  }) async {
    final clientCredentials = await _getClientCredentials(host);

    final formData = {
      'client_id': clientCredentials['client_id'],
      'client_secret': clientCredentials['client_secret'],
      'grant_type': 'password',
      'username': username,
      ...credentials,
    };

    final options = Options(
      headers: <String, dynamic>{
        HttpHeaders.contentTypeHeader: Headers.formUrlEncodedContentType,
        if (otpToken != null) 'x-peertube-otp': otpToken,
      },
    );

    try {
      final response = await httpClient.post(
        buildUri(host, 'api/v1/users/token').toString(),
        data: formData,
        options: options,
      );

      dynamic data = response.data;
      final tokenServer = TokenAPI.fromJson(data);

      return Token(
        clientId: clientCredentials['client_id']!,
        clientSecret: clientCredentials['client_secret']!,
        accessToken: tokenServer.accessToken,
        refreshToken: tokenServer.refreshToken,
        tokenType: tokenServer.tokenType,
      );
    } on DioException catch (e) {
      final code = e.response?.data?['code'];
      switch (code) {
        case 'missing_two_factor':
          throw MFAException();
        case 'invalid_grant':
          throw AuthException();
        case 'invalid_two_factor':
          throw InvalidTwoFactorException();
        default:
          rethrow;
      }
    }
  }

  Future<Map<String, String>> _getClientCredentials(String host) async {
    try {
      final clientResponse = await httpClient.get(
        buildUri(host, 'api/v1/oauth-clients/local').toString(),
      );
      dynamic data = clientResponse.data;
      return {
        'client_id': data['client_id'],
        'client_secret': data['client_secret'],
      };
    } on DioException catch (_) {
      throw Exception('Failed to retrieve client identifiers');
    }
  }

  Future<Account> testToken({
    required Token token,
    required String host,
  }) async {
    final options = Options(
      headers: {
        HttpHeaders.contentTypeHeader: Headers.jsonContentType,
        HttpHeaders.authorizationHeader: 'Bearer ${token.accessToken}',
      },
    );

    try {
      final response = await httpClient.get(
        buildUri(host, 'api/v1/users/me').toString(),
        options: options,
      );

      return Account.fromJson(response.data['account']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Invalid or expired token');
      } else {
        throw Exception('Failed to validate token: ${e.message}');
      }
    }
  }

  Future<Token> refreshToken(Token token, ConnectedAccountSQL account) async {
    final formData = {
      'client_id': token.clientId,
      'client_secret': token.clientSecret,
      'grant_type': 'refresh_token',
      'refresh_token': token.refreshToken,
      'response_type': 'code',
    };

    final options = Options(
      headers: <String, dynamic>{
        HttpHeaders.contentTypeHeader: Headers.formUrlEncodedContentType,
      },
    );

    final response = await httpClient.post(
      account.getApiBaseUrl('/users/token'),
      data: formData,
      options: options,
    );

    dynamic data = response.data;
    final tokenServer = TokenAPI.fromJson(data);

    return Token(
      clientId: token.clientId,
      clientSecret: token.clientSecret,
      accessToken: tokenServer.accessToken,
      refreshToken: tokenServer.refreshToken,
      tokenType: tokenServer.tokenType,
    );
  }

  Future<void> revokeToken(ConnectedAccountSQL account, Token token) async {
    try {
      final options = Options(
        headers: {
          HttpHeaders.authorizationHeader:
              '${token.tokenType} ${token.accessToken}',
        },
      );

      await httpClient.post(
        account.getApiBaseUrl('/users/revoke-token'),
        options: options,
      );
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<void> askResetPassword({
    required String email,
    required String host,
  }) async => await httpClient.post(
    buildUri(host, 'api/v1/users/ask-reset-password').toString(),
    data: {'email': email},
  );
}

class AuthException implements Exception {
  final String message;

  AuthException([this.message = 'Authentication failed']);

  @override
  String toString() => 'AuthException: $message';
}

class MFAException implements Exception {
  final String message;

  MFAException([this.message = 'Missing two factor header']);

  @override
  String toString() => 'MFAException: $message';
}

class InvalidTwoFactorException implements Exception {
  final String message;

  InvalidTwoFactorException([this.message = 'Invalid two factor code']);

  @override
  String toString() => 'InvalideTwoFactorException: $message';
}
