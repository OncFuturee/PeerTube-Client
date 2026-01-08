import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';

import 'package:peertube/features/filters/filters_providers.dart';
import 'package:peertube/routes/settings/interests_screen.dart';
import 'package:peertube/shared/shared.dart';

class FilterByMyInterestsSwitchWidget extends ConsumerWidget {
  const FilterByMyInterestsSwitchWidget({super.key});

  void _showEmptyCategoriesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => TitleContentDialog(
        title: t(context)!.noInterestsTitle,
        content: t(context)!.noInterestsDescription,
      ),
    );
  }

  @override
  Widget build(context, ref) {
    final textTheme = Theme.of(context).textTheme;
    final selectedCategories = ref.watch(selectedCategoriesProvider);
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      title: Text(
        t(context)!.filterByMyInterestsWithCount(selectedCategories.length),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: UnderlinedTextButton(
          onPressed: () => GoRouter.of(context).push('/settings/preferences'),
          text: t(context)!.edit,
          textStyle: textTheme.displaySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ),
      trailing: Semantics(
        label: t(context)!.filterByMyInterests,
        child: Switch(
          value: ref.watch(filterByMyInterestsSwitchProvider),
          onChanged: (value) {
            if (selectedCategories.isNotEmpty) {
              ref.read(filterByMyInterestsSwitchProvider.notifier).state =
                  value;
            } else {
              _showEmptyCategoriesDialog(context);
            }
          },
        ),
      ),
    );
  }
}

class ContentFilterChipsWidget extends ConsumerWidget {
  const ContentFilterChipsWidget({super.key});

  Future<bool> loadAsyncParams(WidgetRef ref) async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    if (account.isLocal) {
      return true;
    } else {
      final config = await ref.read(currentConfigServerProvider.future);
      return compareVersions(config?.serverVersion ?? '0.0.0', '7.2.0') >= 0;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueWidget(
      value: ref.watch(searchVideosFilterProvider(screen: 'explore')),
      dataBuilder: (contentFilterSettings) {
        return SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Row(
                children: [
                  SizedBox(width: 18),

                  if (contentFilterSettings.search != '')
                    Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: FilterChip(
                        showCheckmark: false,
                        label: Text(
                          getVideoSearchSortCriteriaString(
                            context,
                            VideoSearchSortCriteria.matchDesc,
                          ),
                        ),
                        selected:
                            contentFilterSettings.sort ==
                            VideoSearchSortCriteria.matchDesc,
                        onSelected: (isSelected) {
                          ref
                              .read(
                                searchVideosFilterProvider(
                                  screen: 'explore',
                                ).notifier,
                              )
                              .updateState(
                                sort: VideoSearchSortCriteria.matchDesc,
                              );
                        },
                      ),
                    ),
                  CustomFutureBuilder(
                    future: loadAsyncParams(ref),
                    onLoading: SizedBox.shrink(),
                    onError: (error) => SizedBox.shrink(),
                    onData: (show) {
                      return show
                          ? Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: FilterChip(
                                showCheckmark: false,
                                label: Text(
                                  getVideoSearchSortCriteriaString(
                                    context,
                                    VideoSearchSortCriteria.hotDesc,
                                  ),
                                ),
                                selected:
                                    contentFilterSettings.sort ==
                                    VideoSearchSortCriteria.hotDesc,
                                onSelected: (isSelected) {
                                  ref
                                      .read(
                                        searchVideosFilterProvider(
                                          screen: 'explore',
                                        ).notifier,
                                      )
                                      .updateState(
                                        sort: VideoSearchSortCriteria.hotDesc,
                                      );
                                },
                              ),
                            )
                          : SizedBox.shrink();
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: FilterChip(
                      showCheckmark: false,
                      label: Text(
                        getVideoSearchSortCriteriaString(
                          context,
                          VideoSearchSortCriteria.viewsDesc,
                        ),
                      ),
                      selected:
                          contentFilterSettings.sort ==
                          VideoSearchSortCriteria.viewsDesc,
                      onSelected: (isSelected) {
                        ref
                            .read(
                              searchVideosFilterProvider(
                                screen: 'explore',
                              ).notifier,
                            )
                            .updateState(
                              sort: VideoSearchSortCriteria.viewsDesc,
                            );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: FilterChip(
                      showCheckmark: false,
                      label: Text(
                        getVideoSearchSortCriteriaString(
                          context,
                          VideoSearchSortCriteria.likesDesc,
                        ),
                      ),
                      selected:
                          contentFilterSettings.sort ==
                          VideoSearchSortCriteria.likesDesc,
                      onSelected: (isSelected) {
                        ref
                            .read(
                              searchVideosFilterProvider(
                                screen: 'explore',
                              ).notifier,
                            )
                            .updateState(
                              sort: VideoSearchSortCriteria.likesDesc,
                            );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: FilterChip(
                      showCheckmark: false,
                      label: Text(
                        getVideoSearchSortCriteriaString(
                          context,
                          VideoSearchSortCriteria.publishedAtDesc,
                        ),
                      ),
                      selected:
                          contentFilterSettings.sort ==
                          VideoSearchSortCriteria.publishedAtDesc,
                      onSelected: (isSelected) {
                        ref
                            .read(
                              searchVideosFilterProvider(
                                screen: 'explore',
                              ).notifier,
                            )
                            .updateState(
                              sort: VideoSearchSortCriteria.publishedAtDesc,
                            );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  UnderlinedTextButton(
                    onPressed: () {
                      GoRouter.of(context).push('/explore/filters/contents');
                    },
                    text: t(context)!.moreFilters,
                    alignment: Alignment.centerLeft,
                    textStyle: Theme.of(context).textTheme.displaySmall!
                        .copyWith(
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class AllContentFiltersScreen extends ConsumerStatefulWidget {
  const AllContentFiltersScreen({super.key});

  @override
  ConsumerState<AllContentFiltersScreen> createState() =>
      _AllContentFiltersScreenState();
}

class _AllContentFiltersScreenState
    extends ConsumerState<AllContentFiltersScreen> {
  bool? _isLive;
  Map<String, bool> _selectedCategories = {};
  bool _applyButtonVisible = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() {
      isLoading = true;
    });

    final filterSettings = await ref.read(
      searchVideosFilterProvider(screen: 'explore').future,
    );

    setState(() {
      _isLive = filterSettings.isLive;
      _selectedCategories = {
        for (var index in categoriesMap.keys)
          index: filterSettings.categoryOneOf?.contains(index) ?? false,
      };
      isLoading = false;
    });
  }

  void _onCategoryTapped(String index) {
    setState(() {
      _selectedCategories[index] = !_selectedCategories[index]!;
      _applyButtonVisible = true;
    });
  }

  void _onVideoTypeChanged(bool? value) {
    setState(() {
      _isLive = value;
      _applyButtonVisible = true;
    });
  }

  void _applyFilters() {
    ref
        .read(searchVideosFilterProvider(screen: 'explore').notifier)
        .updateState(
          isLive: _isLive,
          categoryOneOf: _selectedCategories.keys
              .where((key) => _selectedCategories[key]!)
              .toList(),
        );
    ref
        .read(platformFilterProvider(screen: 'explore').notifier)
        .updateState(
          categoriesOr: _selectedCategories.keys
              .where((key) => _selectedCategories[key]!)
              .toList(),
        );

    Navigator.pop(context);
  }

  void _resetFilters() async {
    if (ref.read(filterByMyInterestsSwitchProvider)) {
      ref
          .read(searchVideosFilterProvider(screen: 'explore').notifier)
          .applyInterests();
      ref
          .read(platformFilterProvider(screen: 'explore').notifier)
          .applyInterests();
    } else {
      ref.read(searchVideosFilterProvider(screen: 'explore').notifier).reset();
      ref.read(platformFilterProvider(screen: 'explore').notifier).reset();
    }
    final filterSettings = await ref.read(
      searchVideosFilterProvider(screen: 'explore').future,
    );
    setState(() {
      _isLive = filterSettings.isLive;
      _selectedCategories = {
        for (var index in categoriesMap.keys)
          index: filterSettings.categoryOneOf?.contains(index) ?? false,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.videoFilters)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: isLoading
              ? Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const FilterByMyInterestsSwitch(),
                    const SizedBox(height: 16),
                    RadioGroup<bool>(
                      groupValue: _isLive,
                      onChanged: (value) => _onVideoTypeChanged(value),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                t(context)!.displayOnly,
                                style: textTheme.headlineLarge,
                              ),
                              if (_isLive != null)
                                UnderlinedTextButton(
                                  onPressed: () {
                                    _onVideoTypeChanged(null);
                                  },
                                  text: t(context)!.reset,
                                  textStyle: textTheme.displayMedium!,
                                ),
                            ],
                          ),
                          RadioListTile<bool>(
                            title: Text(t(context)!.liveVideos),
                            value: true,
                          ),
                          RadioListTile<bool>(
                            title: Text(t(context)!.vodVideos),
                            value: false,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                    Text(
                      t(context)!.categories,
                      style: textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    UnderlinedTextButton(
                      onPressed: () =>
                          GoRouter.of(context).push('/settings/preferences'),
                      text: t(context)!.updateMyInterests,
                      textStyle: textTheme.labelMedium!,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8.0,
                      children: categoriesMap.keys.map((index) {
                        return FilterChip(
                          showCheckmark: false,
                          label: Text(getCategoryString(context, index)),
                          selected: _selectedCategories[index]!,
                          onSelected: (bool selected) {
                            _onCategoryTapped(index);
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
        ),
      ),
      bottomNavigationBar: Offstage(
        offstage:
            ref
                    .watch(searchVideosFilterProvider(screen: 'explore'))
                    .value
                    ?.isDefault() ==
                true &&
            !_applyButtonVisible,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (ref
                        .watch(searchVideosFilterProvider(screen: 'explore'))
                        .value
                        ?.isDefault() !=
                    true ||
                _applyButtonVisible)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomElevatedButton(
                  onPressed: _resetFilters,
                  child: Text(
                    t(context)!.resetFilters,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            if (_applyButtonVisible)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomElevatedButton(
                  onPressed: _applyFilters,
                  child: Text(t(context)!.apply),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
