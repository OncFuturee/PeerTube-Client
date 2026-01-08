// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joinpeertube_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(joinpeertubeDatasource)
const joinpeertubeDatasourceProvider = JoinpeertubeDatasourceProvider._();

final class JoinpeertubeDatasourceProvider
    extends
        $FunctionalProvider<
          JoinpeertubeDatasource,
          JoinpeertubeDatasource,
          JoinpeertubeDatasource
        >
    with $Provider<JoinpeertubeDatasource> {
  const JoinpeertubeDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'joinpeertubeDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$joinpeertubeDatasourceHash();

  @$internal
  @override
  $ProviderElement<JoinpeertubeDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  JoinpeertubeDatasource create(Ref ref) {
    return joinpeertubeDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JoinpeertubeDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JoinpeertubeDatasource>(value),
    );
  }
}

String _$joinpeertubeDatasourceHash() =>
    r'a9be37d618f648ec36c14a3fbecb1195a55f9a58';

@ProviderFor(platform)
const platformProvider = PlatformFamily._();

final class PlatformProvider
    extends
        $FunctionalProvider<
          AsyncValue<BasePlatform>,
          BasePlatform,
          FutureOr<BasePlatform>
        >
    with $FutureModifier<BasePlatform>, $FutureProvider<BasePlatform> {
  const PlatformProvider._({
    required PlatformFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'platformProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$platformHash();

  @override
  String toString() {
    return r'platformProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<BasePlatform> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BasePlatform> create(Ref ref) {
    final argument = this.argument as String;
    return platform(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PlatformProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$platformHash() => r'dabb9d8cb244a6ce8c03107af54b6ba8693e1c64';

final class PlatformFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<BasePlatform>, String> {
  const PlatformFamily._()
    : super(
        retry: null,
        name: r'platformProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlatformProvider call(String host) =>
      PlatformProvider._(argument: host, from: this);

  @override
  String toString() => r'platformProvider';
}
