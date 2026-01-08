// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(configDatasource)
const configDatasourceProvider = ConfigDatasourceProvider._();

final class ConfigDatasourceProvider
    extends
        $FunctionalProvider<
          ConfigDatasource,
          ConfigDatasource,
          ConfigDatasource
        >
    with $Provider<ConfigDatasource> {
  const ConfigDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$configDatasourceHash();

  @$internal
  @override
  $ProviderElement<ConfigDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConfigDatasource create(Ref ref) {
    return configDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConfigDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConfigDatasource>(value),
    );
  }
}

String _$configDatasourceHash() => r'e5ea049d50ba1cb3047c3535681c71c00f87ce60';

@ProviderFor(configServer)
const configServerProvider = ConfigServerFamily._();

final class ConfigServerProvider
    extends
        $FunctionalProvider<
          AsyncValue<ConfigServer>,
          ConfigServer,
          FutureOr<ConfigServer>
        >
    with $FutureModifier<ConfigServer>, $FutureProvider<ConfigServer> {
  const ConfigServerProvider._({
    required ConfigServerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'configServerProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$configServerHash();

  @override
  String toString() {
    return r'configServerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ConfigServer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ConfigServer> create(Ref ref) {
    final argument = this.argument as String;
    return configServer(ref, host: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ConfigServerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$configServerHash() => r'9a814eb01a04925af19ca9e871de47563ee45ef9';

final class ConfigServerFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ConfigServer>, String> {
  const ConfigServerFamily._()
    : super(
        retry: null,
        name: r'configServerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  ConfigServerProvider call({required String host}) =>
      ConfigServerProvider._(argument: host, from: this);

  @override
  String toString() => r'configServerProvider';
}

@ProviderFor(currentConfigServer)
const currentConfigServerProvider = CurrentConfigServerProvider._();

final class CurrentConfigServerProvider
    extends
        $FunctionalProvider<
          AsyncValue<ConfigServer?>,
          ConfigServer?,
          FutureOr<ConfigServer?>
        >
    with $FutureModifier<ConfigServer?>, $FutureProvider<ConfigServer?> {
  const CurrentConfigServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentConfigServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentConfigServerHash();

  @$internal
  @override
  $FutureProviderElement<ConfigServer?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ConfigServer?> create(Ref ref) {
    return currentConfigServer(ref);
  }
}

String _$currentConfigServerHash() =>
    r'cb296932ffb504eea34a5cc82595f55ae04a3347';

@ProviderFor(configService)
const configServiceProvider = ConfigServiceProvider._();

final class ConfigServiceProvider
    extends $FunctionalProvider<ConfigService, ConfigService, ConfigService>
    with $Provider<ConfigService> {
  const ConfigServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$configServiceHash();

  @$internal
  @override
  $ProviderElement<ConfigService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConfigService create(Ref ref) {
    return configService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConfigService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConfigService>(value),
    );
  }
}

String _$configServiceHash() => r'7efee1bc394ab9e758f33185ff2e63cdd880aab6';

@ProviderFor(serverTranslations)
const serverTranslationsProvider = ServerTranslationsFamily._();

final class ServerTranslationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>?>,
          Map<String, dynamic>?,
          FutureOr<Map<String, dynamic>?>
        >
    with
        $FutureModifier<Map<String, dynamic>?>,
        $FutureProvider<Map<String, dynamic>?> {
  const ServerTranslationsProvider._({
    required ServerTranslationsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'serverTranslationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverTranslationsHash();

  @override
  String toString() {
    return r'serverTranslationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>?> create(Ref ref) {
    final argument = this.argument as String;
    return serverTranslations(ref, locale: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ServerTranslationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverTranslationsHash() =>
    r'6ea1e97bfc8ba8915d58480c8f940100a3c0a480';

final class ServerTranslationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Map<String, dynamic>?>, String> {
  const ServerTranslationsFamily._()
    : super(
        retry: null,
        name: r'serverTranslationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ServerTranslationsProvider call({required String locale}) =>
      ServerTranslationsProvider._(argument: locale, from: this);

  @override
  String toString() => r'serverTranslationsProvider';
}
