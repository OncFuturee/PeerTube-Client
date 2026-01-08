// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(historyDatasource)
const historyDatasourceProvider = HistoryDatasourceProvider._();

final class HistoryDatasourceProvider
    extends
        $FunctionalProvider<
          HistoryDatasource,
          HistoryDatasource,
          HistoryDatasource
        >
    with $Provider<HistoryDatasource> {
  const HistoryDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'historyDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historyDatasourceHash();

  @$internal
  @override
  $ProviderElement<HistoryDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HistoryDatasource create(Ref ref) {
    return historyDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HistoryDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HistoryDatasource>(value),
    );
  }
}

String _$historyDatasourceHash() => r'76961b82832e93746a0035c6e8ddf6fd41eafd9c';
