import 'dart:io';

import 'package:dio/dio.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:peertube/shared/widgets/snackbar.dart';

class DioBasicInterceptor extends Interceptor {
  DioBasicInterceptor({
    required this.getIsOnline,
    required this.errorHandlerDio,
  });

  final Dio errorHandlerDio;
  final bool Function() getIsOnline;
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final headers = await getBasicHeaders(headers: options.headers);
      options.headers.addAll(headers);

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
      return handler.next(err);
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
    } else {
      return handler.next(err);
    }
  }
}
