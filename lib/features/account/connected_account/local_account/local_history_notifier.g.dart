// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_history_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocalHistory)
const localHistoryProvider = LocalHistoryProvider._();

final class LocalHistoryProvider
    extends $AsyncNotifierProvider<LocalHistory, List<LocalHistoryElementSQL>> {
  const LocalHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localHistoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localHistoryHash();

  @$internal
  @override
  LocalHistory create() => LocalHistory();
}

String _$localHistoryHash() => r'e86015c2897e8dd64d533a07f0f160b0dcce118b';

abstract class _$LocalHistory
    extends $AsyncNotifier<List<LocalHistoryElementSQL>> {
  FutureOr<List<LocalHistoryElementSQL>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<LocalHistoryElementSQL>>,
              List<LocalHistoryElementSQL>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<LocalHistoryElementSQL>>,
                List<LocalHistoryElementSQL>
              >,
              AsyncValue<List<LocalHistoryElementSQL>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
