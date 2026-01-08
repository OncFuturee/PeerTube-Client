// import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';

// import 'package:peertube/shared/auth/auth_datasource.dart';
// import 'package:peertube/shared/auth/auth_service.dart';
// import 'package:peertube/shared/auth/token_model.dart';
// import 'package:peertube/shared/peertube_instance/peertube_instance_models.dart';
// import 'package:peertube/shared/storage/secure_storage_service.dart';
// import '../../test_utils.dart';
// import 'auth_service_test.mocks.dart';

// @GenerateNiceMocks([
//   MockSpec<AuthDatasource>(),
//   MockSpec<SecureStorageService>(),
// ])
//TODO
// ignore: invalid_annotation_target
@Skip('Ignore this file')
void main() {
  // group('AuthService', () {
  //   late AuthService authService;
  //   late MockAuthDatasource authDatasource;
  //   late MockSecureStorageService secureStorageService;

  //   setUp(() {
  //     authDatasource = MockAuthDatasource();
  //     secureStorageService = MockSecureStorageService();
  //     authService =
  //         AuthService(auth: authDatasource, storage: secureStorageService);
  //   });

  //   group('login', () {
  //     test('should login successfully', () async {
  //       const username = 'test_user';
  //       const password = 'test_password';
  //       const domain = 'https://example.com';
  //       const accessToken = 'test_access_token';
  //       const refreshToken = 'test_refresh_token';
  //       const clientId = 'test_client_id';
  //       const clientSecret = 'test_client_secret';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       const token = Token(
  //         accessToken: accessToken,
  //         refreshToken: refreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       when(authDatasource.requestToken(username, password))
  //           .thenAnswer((_) async => token);
  //       when(secureStorageService.setToken(any, any))
  //           .thenAnswer((_) async => true);

  //       final result = await authService.login(username, password, instance);

  //       expect(result, true);
  //       verify(authDatasource.requestToken(username, password)).called(1);
  //       verify(
  //         secureStorageService.setToken(
  //           domain,
  //           jsonEncode(token.toJson()),
  //         ),
  //       ).called(1);
  //     });

  //     test('should return false when login fails', () async {
  //       const username = 'test_user';
  //       const password = 'test_password';
  //       const domain = 'https://example.com';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       when(authDatasource.requestToken(username, password))
  //           .thenThrow(Exception());

  //       final result = await authService.login(username, password, instance);

  //       expect(result, false);
  //       verify(authDatasource.requestToken(username, password)).called(1);
  //       verifyNever(secureStorageService.setToken(any, any));
  //     });
  //   });

  //   group('getAccessToken', () {
  //     test('should return access token if available', () async {
  //       const domain = 'https://example.com';
  //       const accessToken = 'test_access_token';
  //       const refreshToken = 'test_refresh_token';
  //       const clientId = 'test_client_id';
  //       const clientSecret = 'test_client_secret';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       const token = Token(
  //         accessToken: accessToken,
  //         refreshToken: refreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       when(secureStorageService.getToken(domain))
  //           .thenAnswer((_) async => jsonEncode(token.toJson()));

  //       final result = await authService.getAccessToken(instance);

  //       expect(result, accessToken);
  //       verify(secureStorageService.getToken(domain)).called(1);
  //     });

  //     test('should return null if access token is not available', () async {
  //       const domain = 'https://example.com';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       when(secureStorageService.getToken(domain))
  //           .thenAnswer((_) async => null);

  //       final result = await authService.getAccessToken(instance);

  //       expect(result, isNull);
  //       verify(secureStorageService.getToken(domain)).called(1);
  //     });
  //   });

  //   group('isLoggedIn', () {
  //     test('should return true if access token is available', () async {
  //       const domain = 'https://example.com';
  //       const accessToken = 'test_access_token';
  //       const refreshToken = 'test_refresh_token';
  //       const clientId = 'test_client_id';
  //       const clientSecret = 'test_client_secret';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       const token = Token(
  //         accessToken: accessToken,
  //         refreshToken: refreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       when(secureStorageService.getToken(domain))
  //           .thenAnswer((_) async => jsonEncode(token.toJson()));

  //       final result = await authService.isLoggedIn(instance);

  //       expect(result, true);
  //       verify(secureStorageService.getToken(domain)).called(1);
  //     });

  //     test('should return false if access token is not available', () async {
  //       const domain = 'https://example.com';

  //       final instance = PeertubeInstanceItem(
  //         domain: domain,
  //         name: 'PeerTube',
  //       );

  //       when(secureStorageService.getToken(domain))
  //           .thenAnswer((_) async => null);

  //       final result = await authService.isLoggedIn(instance);

  //       expect(result, false);
  //       verify(secureStorageService.getToken(domain)).called(1);
  //     });
  //   });

  //   group('refreshToken', () {
  //     test('should refresh token successfully', () async {
  //       final instance = MockedObjects.generateMockCurrentInstance();
  //       const accessToken = 'test_access_token';
  //       const refreshToken = 'test_refresh_token';
  //       const newAccessToken = 'test_new_access_token';
  //       const newRefreshToken = 'test_new_refresh_token';
  //       const clientId = 'test_client_id';
  //       const clientSecret = 'test_client_secret';

  //       const token = Token(
  //         accessToken: accessToken,
  //         refreshToken: refreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       const newToken = Token(
  //         accessToken: newAccessToken,
  //         refreshToken: newRefreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       when(authDatasource.refreshToken(any))
  //           .thenAnswer((_) async => newToken);

  //       when(secureStorageService.getToken(instance.domain.toString()))
  //           .thenAnswer((_) async => jsonEncode(token.toJson()));
  //       when(secureStorageService.setToken(any, any))
  //           .thenAnswer((_) async => true);

  //       final result = await authService.refreshToken(instance);

  //       expect(result, newToken);
  //       verify(secureStorageService.getToken(instance.domain.toString()))
  //           .called(1);
  //       // verify(authDatasource.refreshToken(token)).called(1);
  //       verify(
  //         secureStorageService.setToken(
  //           instance.domain.toString(),
  //           jsonEncode(newToken.toJson()),
  //         ),
  //       ).called(1);
  //     });

  //     test('should throw an exception when refresh token fails', () async {
  //       final instance = MockedObjects.generateMockCurrentInstance();
  //       const accessToken = 'test_access_token';
  //       const refreshToken = 'test_refresh_token';
  //       const clientId = 'test_client_id';
  //       const clientSecret = 'test_client_secret';

  //       const token = Token(
  //         accessToken: accessToken,
  //         refreshToken: refreshToken,
  //         clientId: clientId,
  //         clientSecret: clientSecret,
  //         tokenType: '',
  //       );

  //       when(secureStorageService.getToken(instance.domain.toString()))
  //           .thenAnswer((_) async => jsonEncode(token.toJson()));
  //       when(authDatasource.refreshToken(token)).thenThrow(Exception());

  //       expect(() => authService.refreshToken(instance), throwsException);
  //       verify(secureStorageService.getToken(instance.domain.toString()))
  //           .called(1);
  //       // verify(authDatasource.refreshToken(any)).called(1);
  //       verifyNever(secureStorageService.setToken(any, any));
  //     });

  //     test('should return null if token is not available', () async {
  //       final instance = MockedObjects.generateMockCurrentInstance();

  //       when(secureStorageService.getToken(instance.domain.toString()))
  //           .thenAnswer((_) async => null);

  //       final result = await authService.refreshToken(instance);

  //       expect(result, isNull);
  //       verify(secureStorageService.getToken(instance.domain.toString()))
  //           .called(1);
  //       verifyNever(authDatasource.refreshToken(any));
  //       verifyNever(secureStorageService.setToken(any, any));
  //     });
  //   });
  // });
}
