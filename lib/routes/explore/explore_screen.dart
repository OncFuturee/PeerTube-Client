import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/filters/filters.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

final explorePlatformNumberProvider = StateProvider<int>(
  (ref) => 5,
  name: 'explorePlatformNumberProvider',
);

final showOnboardingDialogProvider = StateProvider<bool>(
  (ref) => false,
  name: 'showOnboardingDialogProvider',
);

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  late TextEditingController _searchController;
  String _prevSearchText = '';
  bool _showPlatforms = false;
  bool _isLoading = true;
  Future<List<Video>> Function(int, int, SearchVideosParams)? _fetchPage;
  late bool isLocal;
  late Key _screenKey;
  late Debouncer _debouncer;
  String? _host;

  @override
  void initState() {
    super.initState();
    _screenKey = UniqueKey();
    showPlatform();
    _searchController = TextEditingController();
    _debouncer = Debouncer(const Duration(milliseconds: 500));
    _loadFetchPage();

    _searchController.addListener(() {
      if (_prevSearchText != _searchController.text) {
        _prevSearchText = _searchController.text;

        _debouncer(() {
          ref
              .read(platformFilterProvider(screen: 'explore').notifier)
              .updateState(search: _searchController.text);

          ref
              .read(searchVideosFilterProvider(screen: 'explore').notifier)
              .updateState(
                search: _searchController.text,
                sort: _searchController.text.isEmpty
                    ? VideoSearchSortCriteria.viewsDesc
                    : VideoSearchSortCriteria.matchDesc,
              );
        });
      }
    });
  }

  Future<void> showPlatform() async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    setState(() {
      isLocal = account.isLocal;
    });
    if (isLocal) {
      setState(() {
        _showPlatforms = true;
      });
      return;
    } else {
      final config = await ref.read(
        configServerProvider(host: account.host).future,
      );
      if (mounted) {
        setState(() {
          _showPlatforms = config.search.remoteUri.users;
        });
      }
    }
  }

  Future<void> _loadFetchPage() async {
    final account = await ref.read(currentConnectedAccountProvider.future);

    if (account.isLocal) {
      final platformHistory = await ref.read(platformHistoryProvider.future);
      _fetchPage = (pageKey, pageSize, params) => ref
          .read(searchServiceProvider)
          .searchOnSepia(
            pageKey: pageKey,
            pageSize: pageSize,
            params: params,
            platformHistory: platformHistory,
          );
    } else {
      final config = await ref.read(
        configServerProvider(host: account.host).future,
      );
      if (mounted) {
        setState(() {
          _host = config.search.searchIndex.enabled ? null : account.host;
        });
      }
      _fetchPage = (pageKey, pageSize, params) => ref
          .read(searchServiceProvider)
          .searchOnPlatform(
            pageKey: pageKey,
            pageSize: pageSize,
            platformHost: account.host,
            params: params,
            config: config,
          );
    }
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ref.read(showOnboardingDialogProvider)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showOnboardingDialog(context);
        ref.read(showOnboardingDialogProvider.notifier).state = false;
      });
    }

    return Scaffold(
      key: _screenKey,
      appBar: AppBar(
        title: Text(t(context)!.explore),
        actions: const [AccountAction()],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _screenKey = UniqueKey();
          });
        },
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 18.0,
                            left: 18.0,
                            right: 18.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomTextFormField(
                                controller: _searchController,
                                hintText: t(context)!.searchPeertubeContent,
                                searchTheme: true,
                                maxLines: 1,
                              ),
                              const FilterByMyInterestsSwitchWidget(),
                            ],
                          ),
                        ),
                        _PlatformSection(showPlatforms: _showPlatforms),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.only(left: 18.0),
                          child: Text(
                            t(context)!.content,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ),
                        const ContentFilterChipsWidget(),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  _VideoListSection(
                    fetchPage: _fetchPage,
                    host: _host,
                    isLocal: isLocal,
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> _showOnboardingDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: t(context)!.explorePeertube,
          textContent: t(context)!.selectionOfPopularContent,
          secondContent: t(context)!.setYourPreferences,
          onConfirm: () async {
            GoRouter.of(context).push('/settings/preferences');
          },
          confirmText: t(context)!.defineMyInterests,
          cancelText: t(context)!.notNow,
        );
      },
    );
  }
}

class _VideoListSection extends ConsumerWidget {
  final Future<List<Video>> Function(int, int, SearchVideosParams)? fetchPage;
  final String? host;
  final bool isLocal;

  const _VideoListSection({
    required this.fetchPage,
    required this.host,
    required this.isLocal,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(searchVideosFilterProvider(screen: 'explore'));

    return asyncValue.when(
      data: (params) => VideoList(
        key: Key(params.hashCode.toString()),
        videoFetcher: VideoFetcher(
          fetch: (pageKey, pageSize) => fetchPage!(pageKey, pageSize, params),
        ),
        host: host,
        listType: VideoListType.sliverList,
        isOnSepiaSearch: isLocal,
      ),
      loading: () => const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) =>
          SliverFillRemaining(child: Center(child: Text('Error: $error'))),
    );
  }
}

class _PlatformSection extends StatelessWidget {
  final bool showPlatforms;
  const _PlatformSection({required this.showPlatforms});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Consumer(
          builder: (context, ref, _) {
            return Offstage(
              offstage:
                  !showPlatforms ||
                  ref.watch(
                    explorePlatformNumberProvider.select((total) => total == 0),
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: Text(
                      t(context)!.platforms,
                      style: textTheme.headlineLarge,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: AsyncValueWidget(
                      value: ref.watch(
                        platformFilterProvider(screen: 'explore'),
                      ),
                      dataBuilder: (params) {
                        return PlatformFilterChipsWidget(
                          params: params,
                          paramsNotifier: ref.watch(
                            platformFilterProvider(screen: 'explore').notifier,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const SizedBox(width: 18),
              PlatformJPTListHorizontal(
                counterProvider: explorePlatformNumberProvider,
              ),
            ],
          ),
        ),
        Consumer(
          builder: (context, ref, _) {
            return Offstage(
              offstage:
                  !showPlatforms ||
                  ref.watch(
                    explorePlatformNumberProvider.select((total) => total == 0),
                  ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () =>
                          GoRouter.of(context).push('/explore/platforms'),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8.5,
                        ),
                        child: Text(
                          t(context)!.showMorePlatforms,
                          style: textTheme.displayLarge!.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
