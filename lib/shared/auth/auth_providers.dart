import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/auth/auth_datasource.dart';
import 'package:peertube/shared/auth/auth_service.dart';
import 'package:peertube/shared/network/network_providers.dart';
import 'package:peertube/shared/storage/storage_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthDatasource authDatasource(Ref ref) =>
    AuthDatasource(httpClient: ref.watch(httpClientProvider));

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) => AuthService(
  auth: ref.watch(authDatasourceProvider),
  storage: ref.watch(secureStorageServiceProvider),
  connectedAccountService: ref.watch(connectedAccountServiceProvider),
  currentConnectedAccount: ref.watch(currentConnectedAccountProvider.notifier),
);

@Riverpod(keepAlive: true)
class ShowLoginDialog extends _$ShowLoginDialog {
  @override
  bool build() => false;

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}
