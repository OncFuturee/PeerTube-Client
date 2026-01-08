// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyboards_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentStoryboard)
const currentStoryboardProvider = CurrentStoryboardProvider._();

final class CurrentStoryboardProvider
    extends $NotifierProvider<CurrentStoryboard, List<Storyboard>> {
  const CurrentStoryboardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentStoryboardProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentStoryboardHash();

  @$internal
  @override
  CurrentStoryboard create() => CurrentStoryboard();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Storyboard> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Storyboard>>(value),
    );
  }
}

String _$currentStoryboardHash() => r'f6f93530186a26a64c4c36a616a0b75002078208';

abstract class _$CurrentStoryboard extends $Notifier<List<Storyboard>> {
  List<Storyboard> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Storyboard>, List<Storyboard>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Storyboard>, List<Storyboard>>,
              List<Storyboard>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
