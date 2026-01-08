// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chapters_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentChapterList)
const currentChapterListProvider = CurrentChapterListProvider._();

final class CurrentChapterListProvider
    extends $NotifierProvider<CurrentChapterList, List<Chapter>> {
  const CurrentChapterListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentChapterListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentChapterListHash();

  @$internal
  @override
  CurrentChapterList create() => CurrentChapterList();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Chapter> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Chapter>>(value),
    );
  }
}

String _$currentChapterListHash() =>
    r'f63b1f26b55f664974c8564fcaaead7929ef569d';

abstract class _$CurrentChapterList extends $Notifier<List<Chapter>> {
  List<Chapter> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Chapter>, List<Chapter>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Chapter>, List<Chapter>>,
              List<Chapter>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
