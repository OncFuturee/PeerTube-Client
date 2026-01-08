// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_params_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlatformFilter)
const platformFilterProvider = PlatformFilterFamily._();

final class PlatformFilterProvider
    extends $AsyncNotifierProvider<PlatformFilter, PlatformParams> {
  const PlatformFilterProvider._({
    required PlatformFilterFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'platformFilterProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$platformFilterHash();

  @override
  String toString() {
    return r'platformFilterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PlatformFilter create() => PlatformFilter();

  @override
  bool operator ==(Object other) {
    return other is PlatformFilterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$platformFilterHash() => r'13c23a70cb498e958a39f5e7ce274d2163e6ddc5';

final class PlatformFilterFamily extends $Family
    with
        $ClassFamilyOverride<
          PlatformFilter,
          AsyncValue<PlatformParams>,
          PlatformParams,
          FutureOr<PlatformParams>,
          String
        > {
  const PlatformFilterFamily._()
    : super(
        retry: null,
        name: r'platformFilterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  PlatformFilterProvider call({required String screen}) =>
      PlatformFilterProvider._(argument: screen, from: this);

  @override
  String toString() => r'platformFilterProvider';
}

abstract class _$PlatformFilter extends $AsyncNotifier<PlatformParams> {
  late final _$args = ref.$arg as String;
  String get screen => _$args;

  FutureOr<PlatformParams> build({required String screen});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(screen: _$args);
    final ref = this.ref as $Ref<AsyncValue<PlatformParams>, PlatformParams>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PlatformParams>, PlatformParams>,
              AsyncValue<PlatformParams>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
