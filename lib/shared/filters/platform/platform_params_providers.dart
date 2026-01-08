import 'package:peertube/features/filters/filters.dart';
import 'package:peertube/shared/filters/platform/platform_params_model.dart';
import 'package:peertube/shared/preferences/preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'platform_params_providers.g.dart';

@Riverpod(keepAlive: true)
class PlatformFilter extends _$PlatformFilter {
  List<String>? _languages;

  @override
  Future<PlatformParams> build({required String screen}) async {
    return await loadLanguages();
  }

  Future<PlatformParams> loadLanguages() async {
    PlatformParams params = buildInitialState();
    _languages = await ref
        .read(userPreferencesServiceProvider)
        .selectedLanguages;

    params = params.copyWith(languagesOr: _languages);
    return params;
  }

  void updateState({
    String? search,
    List<String>? categoriesOr,
    bool? isLive,
    PlatformSortCriteria? sort,
    List<String>? languagesOr,
  }) => state = AsyncValue.data(
    state.requireValue.copyWith(
      search: search ?? state.requireValue.search,
      categoriesOr: categoriesOr ?? state.requireValue.categoriesOr,
      sort: sort ?? state.requireValue.sort,
      languagesOr: languagesOr ?? state.requireValue.languagesOr,
    ),
  );

  PlatformParams interestsFilters() {
    final sharedUtility = ref.read(sharedUtilityProvider);
    return PlatformParams.defaultParams().copyWith(
      search: '',
      categoriesOr: sharedUtility.selectedCategories.toList(),
      languagesOr: _languages,
    );
  }

  void applyInterests() => state = AsyncValue.data(
    state.requireValue.copyWith(
      categoriesOr: ref.read(sharedUtilityProvider).selectedCategories,
    ),
  );

  void cancelInterests() =>
      state = AsyncValue.data(state.requireValue.copyWith(categoriesOr: null));

  void updateLanguages(List<String>? languages) =>
      updateState(languagesOr: languages);

  void reset() => state = AsyncValue.data(
    PlatformParams.defaultParams().copyWith(languagesOr: _languages),
  );

  PlatformParams buildInitialState() {
    if (ref.read(filterByMyInterestsSwitchProvider)) {
      return interestsFilters();
    } else {
      return PlatformParams.defaultParams().copyWith(languagesOr: _languages);
    }
  }
}
