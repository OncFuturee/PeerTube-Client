import 'package:peertube/features/account/connected_account/connected_account_providers.dart';
import 'package:peertube/features/filters/filters.dart';
import 'package:peertube/shared/config/config.dart';
import 'package:peertube/shared/filters/nsfw_filter_enum.dart';
import 'package:peertube/shared/filters/search/search_video_params_model.dart';
import 'package:peertube/shared/preferences/preferences.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_video_params_providers.g.dart';

@Riverpod(keepAlive: true)
class SearchVideosFilter extends _$SearchVideosFilter {
  List<String>? _languages;

  @override
  Future<SearchVideosParams> build({required String screen}) async {
    return await loadLanguages();
  }

  Future<SearchVideosParams> loadLanguages() async {
    SearchVideosParams params = buildInitialState();
    _languages = await ref
        .read(userPreferencesServiceProvider)
        .selectedLanguages;
    final account = await ref.read(currentConnectedAccountProvider.future);
    if (account.isLocal) {
      params = params.copyWith(
        languageOneOf: _languages,
        sort: VideoSearchSortCriteria.hotDesc,
      );
    } else {
      final config = await ref.read(currentConfigServerProvider.future);
      if (compareVersions(config?.serverVersion ?? '0.0.0', '7.2.0') >= 0) {
        params = params.copyWith(
          languageOneOf: _languages,
          sort: VideoSearchSortCriteria.hotDesc,
        );
      } else {
        params = params.copyWith(languageOneOf: _languages);
      }
    }
    return params;
  }

  Future<void> updateState({
    String? search,
    List<String>? categoryOneOf,
    bool? isLive,
    List<String>? tagsOneOf,
    VideoSearchSortCriteria? sort,
    NsfwFilter? nsfw,
    List<String>? languageOneOf,
  }) async {
    final currentState = state.whenData((value) => value).value;

    if (currentState != null) {
      state = AsyncValue.data(
        state.requireValue.copyWith(
          search: search ?? state.requireValue.search,
          categoryOneOf: categoryOneOf ?? state.requireValue.categoryOneOf,
          isLive: isLive ?? state.requireValue.isLive,
          tagsOneOf: tagsOneOf ?? state.requireValue.tagsOneOf,
          sort: sort ?? state.requireValue.sort,
          nsfw: nsfw ?? state.requireValue.nsfw,
          languageOneOf: languageOneOf ?? state.requireValue.languageOneOf,
        ),
      );
    }
  }

  SearchVideosParams interestsFilters() {
    final sharedUtility = ref.read(sharedUtilityProvider);
    return SearchVideosParams(
      search: '',
      categoryOneOf: sharedUtility.selectedCategories.toList(),
      nsfw: NsfwFilter.hide,
      languageOneOf: _languages,
      sort: VideoSearchSortCriteria.viewsDesc,
    );
  }

  void applyInterests() => state = AsyncValue.data(
    state.requireValue.copyWith(
      categoryOneOf: ref.read(sharedUtilityProvider).selectedCategories,
    ),
  );

  void cancelInterests() =>
      state = AsyncValue.data(state.requireValue.copyWith(categoryOneOf: null));

  void updateLanguages(List<String>? languages) =>
      updateState(languageOneOf: languages);

  void reset() => state = AsyncValue.data(
    SearchVideosParams.defaultParams().copyWith(languageOneOf: _languages),
  );

  SearchVideosParams buildInitialState() {
    if (ref.read(filterByMyInterestsSwitchProvider)) {
      return interestsFilters();
    } else {
      return SearchVideosParams.defaultParams().copyWith(
        languageOneOf: _languages,
      );
    }
  }
}
