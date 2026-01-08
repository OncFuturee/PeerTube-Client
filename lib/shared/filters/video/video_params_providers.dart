import 'package:peertube/shared/filters/nsfw_filter_enum.dart';
import 'package:peertube/shared/filters/video/video_params_model.dart';
import 'package:peertube/shared/preferences/preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_params_providers.g.dart';

@riverpod
class VideoFilter extends _$VideoFilter {
  List<String>? _languages;

  @override
  Future<VideoParams> build({required String screen}) async {
    return await loadLanguages();
  }

  Future<VideoParams> loadLanguages() async {
    VideoParams params = buildInitialState();
    _languages = await ref
        .read(userPreferencesServiceProvider)
        .selectedLanguages;
    params = params.copyWith(languageOneOf: _languages);
    return params;
  }

  Future<void> updateState({
    String? search,
    List<int>? categoryOneOf,
    bool? isLive,
    List<String>? tagsOneOf,
    VideoSortCriteria? sort,
    NsfwFilter? nsfw,
    List<String>? languageOneOf,
  }) async {
    final currentState = state.whenData((value) => value).value;

    if (currentState != null) {
      state = AsyncValue.data(
        currentState.copyWith(
          search: search ?? currentState.search,
          categoryOneOf: categoryOneOf ?? currentState.categoryOneOf,
          isLive: isLive ?? currentState.isLive,
          tagsOneOf: tagsOneOf ?? currentState.tagsOneOf,
          sort: sort ?? currentState.sort,
          nsfw: nsfw ?? currentState.nsfw,
          languageOneOf: languageOneOf ?? currentState.languageOneOf,
        ),
      );
    }
  }

  void updateLanguages(List<String>? languages) =>
      updateState(languageOneOf: languages);

  void reset() => state = AsyncValue.data(
    VideoParams.defaultParams().copyWith(languageOneOf: _languages),
  );

  VideoParams buildInitialState() {
    return VideoParams(
      search: '',
      categoryOneOf: [],
      nsfw: NsfwFilter.hide,
      languageOneOf: _languages,
    );
  }
}
