import 'dart:io';

import 'package:dio/dio.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/auth/auth_service.dart';
import 'package:peertube/shared/auth/token_model.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:peertube/shared/widgets/widgets.dart';

class DioAuthenticationInterceptor extends Interceptor {
  static const String bearerPrefix = 'Bearer';

  DioAuthenticationInterceptor({
    required this.asyncAccount,
    required this.auth,
    required this.errorHandlerDio,
    required this.getIsOnline,
    required this.setForceReconnect,
  });

  final Future<ConnectedAccountSQL> asyncAccount;
  final AuthService auth;
  final Dio errorHandlerDio;
  final bool Function() getIsOnline;
  final Future<void> Function() setForceReconnect;

  Future<Token?>? _refreshingToken;

  Future<Map<String, String>> getHeaders({
    required String url,
    Map<String, dynamic>? headers,
  }) async {
    final defaultHeaders = await getBasicHeaders(headers: headers);

    final account = await asyncAccount;
    final uri = Uri.parse(url);
    if (!account.isLocal &&
        (uri.host == account.host || uri.authority == account.host)) {
      final token = await auth.getAccessToken(account);
      if (token != null) {
        defaultHeaders[HttpHeaders.authorizationHeader] =
            '${token.tokenType} ${token.accessToken}';
      }
    }

    return defaultHeaders;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final headers = await getHeaders(url: options.uri.toString());
      for (final entry in headers.entries) {
        options.headers.putIfAbsent(entry.key, () => entry.value);
      }

      return handler.next(options);
    } catch (e) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          error: e,
        ),
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.error is HandshakeException) {
      final handshakeException = err.error as HandshakeException;
      if (handshakeException.osError?.message.contains(
            'CERTIFICATE_VERIFY_FAILED',
          ) ==
          true) {
        CustomSnackbar.showWithoutContext(
          message:
              'SSL Certificate error. Please check your device date & time settings.',
          isSuccess: false,
        );
      }
    } else if (err.response?.statusCode == HttpStatus.tooManyRequests) {
      CustomSnackbar.showWithoutContext(
        message:
            'Too many requests please try again in ${err.response?.headers.value('retry-after')} seconds',
        isSuccess: false,
      );
    } else if (err.type == DioExceptionType.connectionError) {
      while (getIsOnline() == false) {
        await Future.delayed(const Duration(seconds: 1));
      }
      return handler.resolve(await errorHandlerDio.fetch(err.requestOptions));
    } else if (err.response?.statusCode == HttpStatus.unauthorized) {
      final account = await asyncAccount;
      if (account.isLocal) return handler.next(err);

      try {
        if (_refreshingToken != null) {
          final newToken = await _refreshingToken;
          if (newToken != null) {
            err.requestOptions.headers[HttpHeaders.authorizationHeader] =
                '${newToken.tokenType} ${newToken.accessToken}';
            return handler.resolve(
              await errorHandlerDio.fetch(err.requestOptions),
            );
          }
        } else {
          _refreshingToken = auth.refreshToken(account);
          final newToken = await _refreshingToken;
          _refreshingToken = null;
          if (newToken != null) {
            err.requestOptions.headers[HttpHeaders.authorizationHeader] =
                '${newToken.tokenType} ${newToken.accessToken}';
            return handler.resolve(
              await errorHandlerDio.fetch(err.requestOptions),
            );
          }
        }
      } on RefreshTokenExpired {
        await setForceReconnect();
        return;
      } catch (e) {
        _refreshingToken = null;
        return handler.next(err);
      }
    } else {
      return handler.next(err);
    }
  }
}
