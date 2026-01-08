// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_video_params_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchVideosFilter)
const searchVideosFilterProvider = SearchVideosFilterFamily._();

final class SearchVideosFilterProvider
    extends $AsyncNotifierProvider<SearchVideosFilter, SearchVideosParams> {
  const SearchVideosFilterProvider._({
    required SearchVideosFilterFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'searchVideosFilterProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchVideosFilterHash();

  @override
  String toString() {
    return r'searchVideosFilterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SearchVideosFilter create() => SearchVideosFilter();

  @override
  bool operator ==(Object other) {
    return other is SearchVideosFilterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchVideosFilterHash() =>
    r'dd34f45a1fb38f22d41783aabbda97d4f3d7974a';

final class SearchVideosFilterFamily extends $Family
    with
        $ClassFamilyOverride<
          SearchVideosFilter,
          AsyncValue<SearchVideosParams>,
          SearchVideosParams,
          FutureOr<SearchVideosParams>,
          String
        > {
  const SearchVideosFilterFamily._()
    : super(
        retry: null,
        name: r'searchVideosFilterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  SearchVideosFilterProvider call({required String screen}) =>
      SearchVideosFilterProvider._(argument: screen, from: this);

  @override
  String toString() => r'searchVideosFilterProvider';
}

abstract class _$SearchVideosFilter extends $AsyncNotifier<SearchVideosParams> {
  late final _$args = ref.$arg as String;
  String get screen => _$args;

  FutureOr<SearchVideosParams> build({required String screen});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(screen: _$args);
    final ref =
        this.ref as $Ref<AsyncValue<SearchVideosParams>, SearchVideosParams>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SearchVideosParams>, SearchVideosParams>,
              AsyncValue<SearchVideosParams>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
