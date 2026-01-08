// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(httpClient)
const httpClientProvider = HttpClientProvider._();

final class HttpClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const HttpClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return httpClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$httpClientHash() => r'da68cf9cd5fc3fe296ec67e2eae961589ba5cf95';

@ProviderFor(ForceReconnect)
const forceReconnectProvider = ForceReconnectProvider._();

final class ForceReconnectProvider
    extends $NotifierProvider<ForceReconnect, ConnectedAccountSQL?> {
  const ForceReconnectProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forceReconnectProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forceReconnectHash();

  @$internal
  @override
  ForceReconnect create() => ForceReconnect();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectedAccountSQL? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectedAccountSQL?>(value),
    );
  }
}

String _$forceReconnectHash() => r'f11f3d15464de0b88e1f38e681fa5b7df310a0ef';

abstract class _$ForceReconnect extends $Notifier<ConnectedAccountSQL?> {
  ConnectedAccountSQL? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ConnectedAccountSQL?, ConnectedAccountSQL?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConnectedAccountSQL?, ConnectedAccountSQL?>,
              ConnectedAccountSQL?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(authenticationInterceptor)
const authenticationInterceptorProvider = AuthenticationInterceptorProvider._();

final class AuthenticationInterceptorProvider
    extends
        $FunctionalProvider<
          DioAuthenticationInterceptor,
          DioAuthenticationInterceptor,
          DioAuthenticationInterceptor
        >
    with $Provider<DioAuthenticationInterceptor> {
  const AuthenticationInterceptorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authenticationInterceptorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authenticationInterceptorHash();

  @$internal
  @override
  $ProviderElement<DioAuthenticationInterceptor> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DioAuthenticationInterceptor create(Ref ref) {
    return authenticationInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioAuthenticationInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioAuthenticationInterceptor>(value),
    );
  }
}

String _$authenticationInterceptorHash() =>
    r'bb61954eed5a6bd54c07b0094dc7f78dc0d58d46';

@ProviderFor(peertubeClient)
const peertubeClientProvider = PeertubeClientProvider._();

final class PeertubeClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const PeertubeClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'peertubeClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$peertubeClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return peertubeClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$peertubeClientHash() => r'8920e70ee3e42653fcec43f718d4db0008b59fe7';

@ProviderFor(httpService)
const httpServiceProvider = HttpServiceProvider._();

final class HttpServiceProvider
    extends $FunctionalProvider<HttpService, HttpService, HttpService>
    with $Provider<HttpService> {
  const HttpServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpServiceHash();

  @$internal
  @override
  $ProviderElement<HttpService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HttpService create(Ref ref) {
    return httpService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HttpService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HttpService>(value),
    );
  }
}

String _$httpServiceHash() => r'3b4ec4f42a3fa3a96dd825169f44cfbb8ba1b6a6';

@ProviderFor(networkService)
const networkServiceProvider = NetworkServiceProvider._();

final class NetworkServiceProvider
    extends $FunctionalProvider<NetworkService, NetworkService, NetworkService>
    with $Provider<NetworkService> {
  const NetworkServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkServiceHash();

  @$internal
  @override
  $ProviderElement<NetworkService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkService create(Ref ref) {
    return networkService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkService>(value),
    );
  }
}

String _$networkServiceHash() => r'69ecfd62685b0f686a7ad8e9bf2aa05782813979';
