// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(localAccountService)
const localAccountServiceProvider = LocalAccountServiceProvider._();

final class LocalAccountServiceProvider
    extends
        $FunctionalProvider<
          LocalAccountService,
          LocalAccountService,
          LocalAccountService
        >
    with $Provider<LocalAccountService> {
  const LocalAccountServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localAccountServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localAccountServiceHash();

  @$internal
  @override
  $ProviderElement<LocalAccountService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalAccountService create(Ref ref) {
    return localAccountService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalAccountService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalAccountService>(value),
    );
  }
}

String _$localAccountServiceHash() =>
    r'be000ae43650d9d220e33076fe268372efe2b6e0';
