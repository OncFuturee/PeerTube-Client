import 'package:dio/dio.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/auth/auth_providers.dart';
import 'package:peertube/shared/config/config.dart';
import 'package:peertube/shared/current_platform/current_platform_providers.dart';
import 'package:peertube/shared/network/connectivity.dart';
import 'package:peertube/shared/network/dio_authentication_interceptor.dart';
import 'package:peertube/shared/network/dio_basic_interceptor.dart';
import 'package:peertube/shared/network/http_service.dart';
import 'package:peertube/shared/network/network_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_dio/sentry_dio.dart';

part 'network_providers.g.dart';

@Riverpod(keepAlive: true)
Dio httpClient(Ref ref) => Dio()
  ..transformer = BackgroundTransformer()
  ..interceptors.addAll([
    DioBasicInterceptor(
      errorHandlerDio: Dio(),
      getIsOnline: () => ref.read(isOnlineProvider),
    ),
    // LogInterceptor(responseBody: true, requestBody: true),
  ])
  ..addSentry();

@Riverpod(keepAlive: true)
class ForceReconnect extends _$ForceReconnect {
  @override
  ConnectedAccountSQL? build() => null;

  @override
  set state(ConnectedAccountSQL? newState) => super.state = newState;

  ConnectedAccountSQL? update(
    ConnectedAccountSQL? Function(ConnectedAccountSQL? state) cb,
  ) => state = cb(state);
}

@Riverpod(keepAlive: true)
DioAuthenticationInterceptor authenticationInterceptor(Ref ref) =>
    DioAuthenticationInterceptor(
      asyncAccount: ref.watch(currentConnectedAccountProvider.future),
      auth: ref.watch(authServiceProvider),
      errorHandlerDio: Dio(),
      getIsOnline: () => ref.read(isOnlineProvider),
      setForceReconnect: () async {
        final account = await ref.read(currentConnectedAccountProvider.future);
        await ref
            .read(currentPlatformProvider.notifier)
            .updateCurrentPlatform(
              host: account.host,
              lastAccount: account,
              nextAccount: account,
            );
        if (ref.read(forceReconnectProvider) == null) {
          ref.read(forceReconnectProvider.notifier).update((state) => account);
          ref.read(goRouterProvider).go('/login');
        }
      },
    );

@Riverpod(keepAlive: true)
Dio peertubeClient(Ref ref) => Dio()
  ..transformer = BackgroundTransformer()
  ..interceptors.addAll([
    ref.watch(authenticationInterceptorProvider),
    // LogInterceptor(responseBody: true, requestBody: true),
  ])
  ..addSentry();

@Riverpod(keepAlive: true)
HttpService httpService(Ref ref) => HttpService(
  peertubeClient: ref.watch(peertubeClientProvider),
  connectivity: ref.watch(connectivityPluginProvider),
  asyncConfig: ref.watch(currentConfigServerProvider.future),
);

@Riverpod(keepAlive: true)
NetworkService networkService(Ref ref) => NetworkService(
  currentPlatform: ref.watch(currentPlatformProvider),
  asyncAccount: ref.watch(currentConnectedAccountProvider.future),
);
