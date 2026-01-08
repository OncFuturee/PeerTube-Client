import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/current_platform/current_platform_models.dart';

class NetworkService {
  final CurrentPlatformModel? currentPlatform;
  final Future<ConnectedAccountSQL> asyncAccount;
  NetworkService({required this.currentPlatform, required this.asyncAccount});

  Future<bool> isLocalAccount() async {
    final account = await asyncAccount;
    return account.isLocal;
  }

  Future<String> getApiUrl(
    String path, {
    bool localAccountAllowed = true,
  }) async {
    final account = await asyncAccount;
    if (account.isLocal) {
      if (!localAccountAllowed) {
        throw LocalAccountException();
      }
      if (currentPlatform == null) {
        throw StateError(
          'The value of the currentPlatformNonNullableProvider must not be null',
        );
      }
      return currentPlatform!.getApiBaseUrl(path);
    }
    return account.getApiBaseUrl(path);
  }

  Future<String> getHost() async {
    final account = await asyncAccount;
    if (account.isLocal) {
      if (currentPlatform == null) {
        throw StateError(
          'The value of the currentPlatformNonNullableProvider must not be null',
        );
      }
      return currentPlatform!.host;
    }
    return account.host;
  }

  String getHostWithAccount(ConnectedAccountSQL account) {
    if (account.isLocal) {
      if (currentPlatform == null) {
        throw StateError(
          'The value of the currentPlatformNonNullableProvider must not be null',
        );
      }
      return currentPlatform!.host;
    }
    return account.host;
  }
}

class LocalAccountException implements Exception {
  final String message;
  LocalAccountException([
    this.message = 'Local account operation not allowed for this operation.',
  ]);

  @override
  String toString() => 'LocalAccountException: $message';
}
