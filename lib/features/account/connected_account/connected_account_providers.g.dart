// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connected_account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentConnectedAccount)
const currentConnectedAccountProvider = CurrentConnectedAccountProvider._();

final class CurrentConnectedAccountProvider
    extends
        $AsyncNotifierProvider<CurrentConnectedAccount, ConnectedAccountSQL> {
  const CurrentConnectedAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentConnectedAccountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentConnectedAccountHash();

  @$internal
  @override
  CurrentConnectedAccount create() => CurrentConnectedAccount();
}

String _$currentConnectedAccountHash() =>
    r'd6f2973843ff07ad68bf00f51868953eb79f57c8';

abstract class _$CurrentConnectedAccount
    extends $AsyncNotifier<ConnectedAccountSQL> {
  FutureOr<ConnectedAccountSQL> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<ConnectedAccountSQL>, ConnectedAccountSQL>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ConnectedAccountSQL>, ConnectedAccountSQL>,
              AsyncValue<ConnectedAccountSQL>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(connectedAccountService)
const connectedAccountServiceProvider = ConnectedAccountServiceProvider._();

final class ConnectedAccountServiceProvider
    extends
        $FunctionalProvider<
          ConnectedAccountService,
          ConnectedAccountService,
          ConnectedAccountService
        >
    with $Provider<ConnectedAccountService> {
  const ConnectedAccountServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectedAccountServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectedAccountServiceHash();

  @$internal
  @override
  $ProviderElement<ConnectedAccountService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConnectedAccountService create(Ref ref) {
    return connectedAccountService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectedAccountService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectedAccountService>(value),
    );
  }
}

String _$connectedAccountServiceHash() =>
    r'5f5757ed4a0e50c0f0e93952bfe84bd9745c2fb9';
