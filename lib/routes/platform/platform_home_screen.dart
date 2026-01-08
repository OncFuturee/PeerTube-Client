import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:url_launcher/url_launcher.dart';

const videoPath = '/videos';

final platformHomeScreenNumberLivesProvider = StateProvider<int>(
  (ref) => 1,
  name: 'platformHomeScreenNumberLivesProvider',
);

class PlatformHomeScreen extends ConsumerStatefulWidget {
  const PlatformHomeScreen({super.key});

  @override
  ConsumerState<PlatformHomeScreen> createState() => _PlatformHomeScreenState();
}

class _PlatformHomeScreenState extends ConsumerState<PlatformHomeScreen> {
  late TextEditingController _searchController;
  String _prevSearchText = '';
  late Debouncer _debouncer;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _debouncer = Debouncer(const Duration(milliseconds: 500));

    _searchController.addListener(() {
      if (_prevSearchText != _searchController.text) {
        _prevSearchText = _searchController.text;

        _debouncer(() {
          ref
              .read(
                searchVideosFilterProvider(screen: 'platform_home').notifier,
              )
              .updateState(search: _searchController.text);

          if (_isSearching != _searchController.text.isNotEmpty) {
            setState(() {
              _isSearching = _searchController.text.isNotEmpty;
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final platform = ref.watch(currentPlatformNonNullableProvider);

    if (ref.watch(showLoginDialogProvider)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (ModalRoute.of(context)?.isCurrent == true) {
          _showOnboardingDialog(context, ref, platform);
          ref.read(showLoginDialogProvider.notifier).update((_) => false);
        }
      });
    }

    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) {
        final isLocal = account.isLocal || platform.host.contains(account.host);

        return _isSearching
            ? _buildSearchView(context, account, platform)
            : _buildDefaultView(context, account, platform, isLocal);
      },
    );
  }

  Widget _buildSearchView(
    BuildContext context,
    ConnectedAccountSQL account,
    CurrentPlatformModel platform,
  ) {
    final searchTabTitles = [TabTitle(title: 'Results')];
    final searchTabViews = [
      AsyncValueWidget(
        value: ref.watch(searchVideosFilterProvider(screen: 'platform_home')),
        dataBuilder: (params) => VideoList(
          videoFetcher: VideoFetcher(
            fetch: (pageKey, pageSize) => ref
                .read(searchServiceProvider)
                .searchOnPlatform(
                  pageKey: pageKey,
                  pageSize: pageSize,
                  platformHost: account.isLocal ? platform.host : account.host,
                  params: params.copyWith(
                    search: _searchController.text,
                    host: platform.host,
                    sort: VideoSearchSortCriteria.matchDesc,
                  ),
                ),
          ),
          wantKeepAlive: true,
          host: platform.host,
          key: GlobalKey(),
        ),
      ),
    ];

    return TabbedPageScaffold(
      key: ValueKey('search_${account.hashCode}_${platform.hashCode}'),
      appBar: AppBar(
        title: Text(platform.name, overflow: TextOverflow.ellipsis),
        actions: const [AccountAction()],
      ),
      headerContent: _buildHeaderContent(context, platform),
      tabTitles: searchTabTitles,
      tabViews: searchTabViews,
    );
  }

  Widget _buildDefaultView(
    BuildContext context,
    ConnectedAccountSQL account,
    CurrentPlatformModel platform,
    bool isLocal,
  ) {
    final localTabTitles = [
      TabTitle(title: t(context)!.presentation),
      //   TabTitle(title: 'Discover'),
      TabTitle(title: t(context)!.trending),
      TabTitle(title: t(context)!.recentlyAdded),
      TabTitle(title: t(context)!.localVideos),
    ];
    final localTabViews = [
      PresentationScreen(isLocal: isLocal),
      // Center(
      //   child: Text('Discover 🚧'),
      // ),
      VideoList(
        videoFetcher: VideoFetcher(
          fetch: (pageKey, pageSize) => ref
              .read(videoServiceProvider)
              .getTrendingVideos(
                pageKey,
                pageSize,
                params: VideoParams.defaultParams(),
              ),
        ),
        wantKeepAlive: true,
        host: platform.host,
        key: GlobalKey(),
      ),
      VideoList(
        videoFetcher: VideoFetcher(
          fetch: (pageKey, pageSize) => ref
              .read(videoServiceProvider)
              .getRecentVideos(
                pageKey,
                pageSize,
                params: VideoParams.defaultParams(),
              ),
        ),
        wantKeepAlive: true,
        host: platform.host,
        key: GlobalKey(),
      ),
      VideoList(
        videoFetcher: VideoFetcher(
          fetch: (pageKey, pageSize) => ref
              .read(videoServiceProvider)
              .getLocalVideos(
                pageKey,
                pageSize,
                params: VideoParams.defaultParams(),
              ),
        ),
        wantKeepAlive: true,
        host: platform.host,
        key: GlobalKey(),
      ),
    ];

    final remoteTabTitles = [TabTitle(title: t(context)!.presentation)];
    final remoteTabViews = [
      isLocal
          ? const SizedBox.shrink()
          : AsyncValueWidget(
              value: ref.watch(configServerProvider(host: account.host)),
              dataBuilder: (config) => PresentationScreen(
                isLocal: isLocal,
                account: account,
                config: config,
              ),
            ),
    ];

    return TabbedPageScaffold(
      key: ValueKey('default_${account.hashCode}_${platform.hashCode}'),
      appBar: AppBar(
        title: Text(platform.name, overflow: TextOverflow.ellipsis),
        actions: const [AccountAction()],
      ),
      headerContent: _buildHeaderContent(context, platform),
      tabTitles: isLocal ? localTabTitles : remoteTabTitles,
      tabViews: isLocal ? localTabViews : remoteTabViews,
    );
  }

  Widget _buildHeaderContent(
    BuildContext context,
    CurrentPlatformModel platform,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 18.0, top: 16),
          child: PlatformHistoryCarousel(
            onChange: (_) => _searchController.clear(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0),
          child: ListTile(
            title: Text(
              platform.shortDescription,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
              overflow: TextOverflow.clip,
            ),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              GoRouter.of(context).push('/about');
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 8.0, right: 8.0),
          child: Row(
            children: [
              // Container(
              //   decoration: BoxDecoration(
              //     border: Border.all(
              //       color: Theme.of(
              //         context,
              //       ).colorScheme.surfaceContainerHighest,
              //     ),
              //     shape: BoxShape.circle,
              //   ),
              //   child: IconButton(
              //     onPressed: () => {},
              //     icon: Icon(
              //       LucideIcons.settings2,
              //       semanticLabel: 'Filter',
              //     ),
              //   ),
              // ),
              // SizedBox(width: 8.0),
              Expanded(
                child: CustomTextFormField(
                  labelText: 'Search on ${platform.name}',
                  searchTheme: true,
                  controller: _searchController,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showOnboardingDialog(
    BuildContext context,
    WidgetRef ref,
    CurrentPlatformModel platform,
  ) async => showDialog(
    context: context,
    builder: (context) {
      final textTheme = Theme.of(context).textTheme;
      final colorScheme = Theme.of(context).colorScheme;
      return CustomDialog(
        content: SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          child: Column(
            children: [
              SizedBox(height: 32),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  border: Border.all(width: 2, color: colorScheme.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: AvatarBuilder(
                    name: platform.name,
                    host: platform.host,
                    actorImageList: platform.avatars,
                    size: 50.0,
                    borderRadius: 12,
                    borderColor: Colors.transparent,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text(
                t(context)!.youAreCurrentlyOnThePlatform,
                style: textTheme.headlineLarge!.copyWith(
                  color: colorScheme.onSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                platform.name,
                style: textTheme.headlineLarge!.copyWith(fontSize: 28),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.95,
                height: 60,
                child: TextButton(
                  onPressed: () async {
                    final config = await ref.read(
                      currentConfigServerProvider.future,
                    );
                    final plugin = config?.plugin.registeredExternalAuths
                        .firstWhereOrNull(
                          (e) =>
                              e.npmName ==
                              'peertube-plugin-auth-openid-connect',
                        );
                    if (plugin != null &&
                        plugin.version.startsWith('0.') == false &&
                        compareVersions(
                              config?.serverVersion ?? '0.0.0',
                              '7.3.0',
                            ) >=
                            0 &&
                        config
                                ?.client
                                .menu
                                .login
                                .redirectOnSingleExternalAuth ==
                            true) {
                      if (context.mounted) {
                        final url = Uri.https(
                          platform.host,
                          '/plugins/auth-openid-connect/${plugin.version}/auth/openid-connect',
                          {
                            'externalRedirectUri':
                                'peertube://joinpeertube.org/openid-loading',
                          },
                        );
                        launchUrl(url, mode: LaunchMode.externalApplication);
                      }
                    } else if (context.mounted) {
                      Navigator.of(context).pop();
                      GoRouter.of(context).push('/login');
                    }
                  },
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<OutlinedBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        side: BorderSide(color: colorScheme.onSecondary),
                      ),
                    ),
                  ),
                  child: Text(
                    t(context)!.loginToPlatformName(platform.name),
                    style: textTheme.headlineLarge!,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Center(
                child: UnderlinedTextButton(
                  onPressed: () {
                    if (context.mounted) {
                      ref
                          .read(showLoginDialogProvider.notifier)
                          .update((_) => true);
                      Navigator.of(context).pop();
                      GoRouter.of(context).go('/explore/platforms');
                    }
                  },
                  text: t(context)!.searchForAnotherPlatform,
                  textStyle: textTheme.displayLarge!,
                  alignment: Alignment.center,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class NoPlatformScreen extends ConsumerWidget {
  const NoPlatformScreen({super.key});

  @override
  Widget build(context, ref) {
    if (ref.watch(currentPlatformProvider) != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        GoRouter.of(context).go('/platform');
      });
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.noPlatformSelected),
        actions: const [AccountAction()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/sepia/pointing.png',
              height: 150.0,
              semanticLabel: t(context)!.sepiaPointing,
            ),
            const SizedBox(height: 20.0),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.03,
              ),
              child: Text(
                t(context)!.pleaseChooseAPlatform,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 20.0),
            CustomElevatedButton(
              onPressed: () {
                GoRouter.of(context).go('/explore');
              },
              child: Text(t(context)!.backToExplore),
            ),
          ],
        ),
      ),
    );
  }
}

class PresentationScreen extends ConsumerStatefulWidget {
  const PresentationScreen({
    required this.isLocal,
    this.account,
    this.config,
    super.key,
  });

  final bool isLocal;
  final ConnectedAccountSQL? account;
  final ConfigServer? config;

  @override
  ConsumerState<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends ConsumerState<PresentationScreen>
    with AutomaticKeepAliveClientMixin<PresentationScreen> {
  Key _refreshKey = UniqueKey();

  @override
  bool get wantKeepAlive => true;
  bool get isLocal => widget.isLocal;
  ConnectedAccountSQL? get account => widget.account;
  ConfigServer? get config => widget.config;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final platform = ref.watch(currentPlatformNonNullableProvider);
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _refreshKey = UniqueKey();
        });
      },
      child: CustomScrollView(
        key: _refreshKey,
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                if (ref.watch(platformHomeScreenNumberLivesProvider) > 0)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18.0,
                        vertical: 8.0,
                      ),
                      child: Row(
                        children: [
                          Text(
                            t(context)!.currentLives,
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: VideoList(
                    videoFetcher: VideoFetcher(
                      fetch: isLocal
                          ? (pageKey, pageSize) => ref
                                .read(videoServiceProvider)
                                .getLiveVideos(
                                  pageKey,
                                  pageSize,
                                  params: VideoParams.defaultParams(),
                                )
                          : (pageKey, pageSize) => ref
                                .read(searchServiceProvider)
                                .searchOnPlatform(
                                  pageKey: pageKey,
                                  pageSize: pageSize,
                                  platformHost: account!.host,
                                  params: SearchVideosParams(
                                    search: '',
                                    categoryOneOf: [],
                                    isLive: true,
                                    host: platform.host,
                                    // languageOneOf: languages,
                                    sort:
                                        VideoSearchSortCriteria.publishedAtDesc,
                                  ),
                                  config: config!,
                                ),
                    ),
                    listType: VideoListType.listViewHorizontal,
                    host: isLocal ? platform.host : null,
                    key: GlobalKey(),
                    counterProvider: platformHomeScreenNumberLivesProvider,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 8.0,
                    ),
                    child: Row(
                      children: [
                        Text(
                          t(context)!.onlineVideos,
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          VideoList(
            videoFetcher: VideoFetcher(
              fetch: isLocal
                  ? (pageKey, pageSize) => ref
                        .read(videoServiceProvider)
                        .getNonLiveVideos(
                          pageKey,
                          pageSize,
                          params: VideoParams.defaultParams(),
                        )
                  : (pageKey, pageSize) => ref
                        .read(searchServiceProvider)
                        .searchOnPlatform(
                          pageKey: pageKey,
                          pageSize: pageSize,
                          platformHost: account!.host,
                          params: SearchVideosParams(
                            search: '',
                            categoryOneOf: [],
                            isLive: false,
                            host: platform.host,
                            // languageOneOf: languages,
                            sort: VideoSearchSortCriteria.publishedAtDesc,
                          ),
                          config: config!,
                        ),
            ),
            wantKeepAlive: true,
            host: isLocal ? platform.host : null,
            key: GlobalKey(),
            listType: VideoListType.sliverList,
          ),
        ],
      ),
    );
  }
}
