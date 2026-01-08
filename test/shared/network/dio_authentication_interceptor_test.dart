import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/auth/auth_service.dart';
import 'package:peertube/shared/auth/token_model.dart';
import 'package:peertube/shared/environment/environment.dart';
import 'package:peertube/shared/network/dio_authentication_interceptor.dart';
import '../../test_utils.dart';
import 'dio_authentication_interceptor_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<RequestInterceptorHandler>(),
  MockSpec<ErrorInterceptorHandler>(),
  MockSpec<AuthService>(),
])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('AuthenticationInterceptor', () {
    late MockRequestInterceptorHandler requestHandler;
    late MockErrorInterceptorHandler errorHandler;
    late MockAuthService authService;

    late DioAuthenticationInterceptor authenticationInterceptor;
    late Dio dio;

    late ConnectedAccountSQL mockConnectedAccountSQL;
    late Future<ConnectedAccountSQL> asyncMockConnectedAccountSQL;
    setUp(() {
      PackageInfo.setMockInitialValues(
        appName: 'demoTest',
        packageName: 'com.example.demo',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '1',
      );

      requestHandler = MockRequestInterceptorHandler();
      errorHandler = MockErrorInterceptorHandler();
      authService = MockAuthService();
      dio = Dio();

      dio.interceptors.add(DioLoggingInterceptor());

      mockConnectedAccountSQL = MockedObjects.generateMockConnectedAccountSQL();
      asyncMockConnectedAccountSQL = Future.value(mockConnectedAccountSQL);

      authenticationInterceptor = DioAuthenticationInterceptor(
        asyncAccount: asyncMockConnectedAccountSQL,
        auth: authService,
        errorHandlerDio: dio,
        getIsOnline: () => true,
        setForceReconnect: () async {},
      );
    });

    group('onRequest', () {
      test(
        'should add the ${HttpHeaders.contentTypeHeader} header to the request options',
        () async {
          authenticationInterceptor.onRequest(mockOptions, requestHandler);

          // Hack to wait the Future secureStorage.getToken() is completed
          await Future.delayed(const Duration(milliseconds: 0));

          verify(
            requestHandler.next(
              argThat(
                isA<RequestOptions>().having(
                  (p0) => p0.headers,
                  'headers',
                  containsPair(
                    HttpHeaders.contentTypeHeader,
                    'application/json',
                  ),
                ),
              ),
            ),
          ).called(1);
          verifyNever(requestHandler.reject(any));
        },
      );

      test('should add the correct User-Agent header', () async {
        final packageInfo = await PackageInfo.fromPlatform();
        final appName = packageInfo.appName.toLowerCase().replaceAll(' ', '-');
        final version = packageInfo.version;

        final expectedUserAgent =
            '$appName-${Environment.instance.buildType.toShortString()}/$version';

        authenticationInterceptor.onRequest(mockOptions, requestHandler);

        // Hack to wait the Future secureStorage.getToken() is completed
        await Future.delayed(const Duration(milliseconds: 0));

        verify(
          requestHandler.next(
            argThat(
              isA<RequestOptions>().having(
                (opts) => opts.headers[HttpHeaders.userAgentHeader],
                'User-Agent header',
                equals(expectedUserAgent),
              ),
            ),
          ),
        ).called(1);
      });

      test(
        'should add the ${HttpHeaders.authorizationHeader} header to the request options when token for selected peertube instance is not null',
        () async {
          when(
            authService.getAccessToken(mockConnectedAccountSQL),
          ).thenAnswer((_) async => mockToken);

          authenticationInterceptor.onRequest(mockOptions, requestHandler);

          // Hack to wait the Future secureStorage.getToken() is completed
          await Future.delayed(const Duration(milliseconds: 0));

          verify(
            requestHandler.next(
              argThat(
                isA<RequestOptions>().having(
                  (p0) => p0.headers,
                  'headers',
                  containsPair(
                    HttpHeaders.authorizationHeader,
                    '${DioAuthenticationInterceptor.bearerPrefix} ${mockToken.accessToken}',
                  ),
                ),
              ),
            ),
          ).called(1);
          verifyNever(requestHandler.reject(any));
        },
      );
      test(
        'should not add the ${HttpHeaders.authorizationHeader} header to the request options when url is different from account',
        () async {
          authenticationInterceptor.onRequest(
            RequestOptions(path: 'https://mock2.host.com'),
            requestHandler,
          );

          // Hack to wait the Future secureStorage.getToken() is completed
          await Future.delayed(const Duration(milliseconds: 0));

          verify(
            requestHandler.next(
              argThat(
                isA<RequestOptions>().having(
                  (p0) =>
                      p0.headers.containsKey(HttpHeaders.authorizationHeader),
                  'has authorization header',
                  isFalse,
                ),
              ),
            ),
          ).called(1);
          verifyNever(requestHandler.reject(any));
          verifyNever(authService.getAccessToken(mockConnectedAccountSQL));
        },
      );

      test(
        'should reject with DioException type ${DioExceptionType.cancel} when getting access token failed',
        () async {
          final mockException = Exception('get token failed');
          when(authService.getAccessToken(mockConnectedAccountSQL)).thenAnswer((
            _,
          ) {
            throw mockException;
          });

          authenticationInterceptor.onRequest(mockOptions, requestHandler);

          // Hack to wait the Future secureStorage.getToken() is completed
          await Future.delayed(const Duration(milliseconds: 0));

          verify(
            requestHandler.reject(
              argThat(
                isA<DioException>()
                    .having(
                      (p0) => p0.requestOptions,
                      'requestOptions',
                      equals(mockOptions),
                    )
                    .having((p0) => p0.type, 'type', DioExceptionType.cancel)
                    .having((p0) => p0.error, 'error', equals(mockException)),
              ),
            ),
          ).called(1);
          // verifyNever(requestHandler.next(any));
        },
      );
    });

    group('onError', () {
      test('should refresh token and retry request successfully', () async {
        final mockErrorResponse = Response(
          requestOptions: mockOptions,
          statusCode: HttpStatus.unauthorized,
        );

        final mockException = DioException(
          requestOptions: mockOptions,
          response: mockErrorResponse,
        );

        const newAccessToken = 'new_access_token';
        const newToken = Token(
          accessToken: newAccessToken,
          clientId: 'id',
          clientSecret: 'secret',
          refreshToken: 'refresh',
          tokenType: 'Bearer',
        );

        when(
          authService.refreshToken(mockConnectedAccountSQL),
        ).thenAnswer((_) async => newToken);

        // when(dio.fetch(mockOptions)).thenAnswer(
        //   (_) async => Response(requestOptions: mockOptions, data: {}),
        // );

        await authenticationInterceptor.onError(mockException, errorHandler);

        verify(authService.refreshToken(mockConnectedAccountSQL)).called(1);

        // verify(
        //   errorHandler.resolve(any),
        // ).called(1);
      });

      // test('should handle error when refreshToken fails', () async {
      //   final mockErrorResponse = Response(
      //     requestOptions: mockOptions,
      //     statusCode: HttpStatus.unauthorized,
      //   );

      //   final mockException = DioException(
      //     requestOptions: mockOptions,
      //     response: mockErrorResponse,
      //   );

      //   when(authService.refreshToken(mockConnectedAccountSQL))
      //       .thenThrow(Exception('Refresh token failed'));

      //   expect(
      //     () async => await authenticationInterceptor.onError(
      //       mockException,
      //       errorHandler,
      //     ),
      //     throwsA(
      //       isA<Exception>(),
      //     ),
      //   );
      //   verify(authService.refreshToken(mockConnectedAccountSQL)).called(1);
      // });

      test('should pass through other errors', () async {
        final mockException = DioException(
          requestOptions: mockOptions,
          error: Exception('Other error occurred'),
        );

        authenticationInterceptor.onError(mockException, errorHandler);

        //TODO
      });
    });
  });
}

const mockToken = Token(
  accessToken: 'mock_access_token',
  clientId: 'mock_id',
  clientSecret: 'mock_secret',
  refreshToken: 'mock_refresh',
  tokenType: 'Bearer',
);

final mockOptions = RequestOptions(path: 'https://mock.host.com');
