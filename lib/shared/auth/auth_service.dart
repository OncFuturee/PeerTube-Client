import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/auth/auth_datasource.dart';
import 'package:peertube/shared/auth/token_model.dart';
import 'package:peertube/shared/config/config_models.dart';
import 'package:peertube/shared/storage/secure_storage_service.dart';
import 'package:peertube/shared/utils/utils.dart';

class RefreshTokenExpired implements Exception {
  final String message;
  RefreshTokenExpired([this.message = 'Refresh token has expired.']);
}

class AuthService {
  final AuthDatasource auth;
  final SecureStorageService storage;
  final ConnectedAccountService connectedAccountService;
  final CurrentConnectedAccount currentConnectedAccount;

  AuthService({
    required this.storage,
    required this.auth,
    required this.connectedAccountService,
    required this.currentConnectedAccount,
  });

  Future<void> login({
    required String username,
    required String password,
    required String host,
    String? otpToken,
    required ConfigServer config,
    required bool forceReconnect,
  }) async {
    final Token token = await auth.requestToken(
      username: username,
      password: password,
      otpToken: otpToken,
      host: host,
    );
    await _handleLogin(token, username, host, config, forceReconnect);
  }

  Future<void> loginExternalAuth({
    required String username,
    required String externalAuthToken,
    required String host,
    String? otpToken,
    required ConfigServer config,
    required bool forceReconnect,
  }) async {
    final Token token = await auth.requestTokenExternalAuth(
      username: username,
      externalAuthToken: externalAuthToken,
      host: host,
    );
    await _handleLogin(token, username, host, config, forceReconnect);
  }

  Future<void> _handleLogin(
    Token token,
    String username,
    String host,
    ConfigServer config,
    bool forceReconnect,
  ) async {
    final account = await auth.testToken(token: token, host: host);
    final avatarPath = getImagePathForSize(account.avatars, 60);

    ConnectedAccountSQL connectedAccount;

    if (!forceReconnect) {
      connectedAccount = await connectedAccountService.addConnectedAccount(
        username: account.name,
        host: host,
        favoriteIfNoneExists: config.search.remoteUri.users,
        displayName: account.displayName,
        avatarUrl: avatarPath == null
            ? null
            : buildUri(host, avatarPath).toString(),
      );
    } else {
      connectedAccount = await connectedAccountService
          .getAccountByUsernameAndHost(username, host);

      await connectedAccountService.updateLastAccessForIds([
        connectedAccount.id!,
      ]);
    }

    await storage.setToken(
      _getStorageKey(connectedAccount),
      jsonEncode(token.toJson()),
    );

    await currentConnectedAccount.loadCurrentAccount(connectedAccount.id!);
  }

  Future<Token?> getAccessToken(ConnectedAccountSQL account) async {
    final tokenJson = await storage.getToken(_getStorageKey(account));
    if (tokenJson != null) {
      return Token.fromJson(jsonDecode(tokenJson));
    }
    return null;
  }

  Future<Token?> refreshToken(ConnectedAccountSQL account) async {
    final tokenJson = await storage.getToken(_getStorageKey(account));
    if (tokenJson != null) {
      Token token = Token.fromJson(jsonDecode(tokenJson));
      try {
        final Token newToken = await auth.refreshToken(token, account);
        await storage.removeToken(_getStorageKey(account));
        await storage.setToken(
          _getStorageKey(account),
          jsonEncode(newToken.toJson()),
        );
        return newToken;
      } catch (e) {
        if (e is DioException && e.response?.statusCode == 400) {
          throw RefreshTokenExpired();
        }
        rethrow;
      }
    }
    return null;
  }

  Future<void> logout(ConnectedAccountSQL account) async {
    final token = await getAccessToken(account);

    try {
      await auth.revokeToken(account, token!);
    } catch (_) {}
    await storage.removeToken(_getStorageKey(account));
    await connectedAccountService.deleteAccount(account.id);
  }

  Future<void> askResetPassword({
    required String email,
    required String host,
  }) async {
    await auth.askResetPassword(email: email, host: host);
  }

  String _getStorageKey(ConnectedAccountSQL account) =>
      account.username + account.host;
}
