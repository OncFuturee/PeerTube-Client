// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filters_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FilterByMyInterestsSwitch)
const filterByMyInterestsSwitchProvider = FilterByMyInterestsSwitchProvider._();

final class FilterByMyInterestsSwitchProvider
    extends $NotifierProvider<FilterByMyInterestsSwitch, bool> {
  const FilterByMyInterestsSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filterByMyInterestsSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filterByMyInterestsSwitchHash();

  @$internal
  @override
  FilterByMyInterestsSwitch create() => FilterByMyInterestsSwitch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$filterByMyInterestsSwitchHash() =>
    r'f62754481c8fd08f5f3c97adb31cddeff4616db5';

abstract class _$FilterByMyInterestsSwitch extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
