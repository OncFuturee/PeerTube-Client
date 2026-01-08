// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(abuseDatasource)
const abuseDatasourceProvider = AbuseDatasourceProvider._();

final class AbuseDatasourceProvider
    extends
        $FunctionalProvider<AbuseDatasource, AbuseDatasource, AbuseDatasource>
    with $Provider<AbuseDatasource> {
  const AbuseDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'abuseDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$abuseDatasourceHash();

  @$internal
  @override
  $ProviderElement<AbuseDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AbuseDatasource create(Ref ref) {
    return abuseDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AbuseDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AbuseDatasource>(value),
    );
  }
}

String _$abuseDatasourceHash() => r'13fd9bac42c098747305dabc507397fe3f5f973b';

@ProviderFor(abuseService)
const abuseServiceProvider = AbuseServiceProvider._();

final class AbuseServiceProvider
    extends $FunctionalProvider<AbuseService, AbuseService, AbuseService>
    with $Provider<AbuseService> {
  const AbuseServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'abuseServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$abuseServiceHash();

  @$internal
  @override
  $ProviderElement<AbuseService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AbuseService create(Ref ref) {
    return abuseService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AbuseService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AbuseService>(value),
    );
  }
}

String _$abuseServiceHash() => r'db03b700e5dae4cb6c8f1d0b11e5d2cd7d043276';
