// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(searchDatasource)
const searchDatasourceProvider = SearchDatasourceProvider._();

final class SearchDatasourceProvider
    extends
        $FunctionalProvider<
          SearchDatasource,
          SearchDatasource,
          SearchDatasource
        >
    with $Provider<SearchDatasource> {
  const SearchDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchDatasourceHash();

  @$internal
  @override
  $ProviderElement<SearchDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SearchDatasource create(Ref ref) {
    return searchDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchDatasource>(value),
    );
  }
}

String _$searchDatasourceHash() => r'e0c107ff54f9a0d851c7fd589934437d1a7d7506';

@ProviderFor(searchService)
const searchServiceProvider = SearchServiceProvider._();

final class SearchServiceProvider
    extends $FunctionalProvider<SearchService, SearchService, SearchService>
    with $Provider<SearchService> {
  const SearchServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchServiceHash();

  @$internal
  @override
  $ProviderElement<SearchService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SearchService create(Ref ref) {
    return searchService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchService>(value),
    );
  }
}

String _$searchServiceHash() => r'998ddd4ea2e84365d25da284fbed459879136434';
