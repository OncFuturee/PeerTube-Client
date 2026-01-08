import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/connected_account/connected_account_providers.dart';
import 'package:peertube/features/filters/filters.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/abuse/abuse.dart';
import 'package:peertube/routes/account_screen.dart';
import 'package:peertube/routes/creator/creator.dart';
import 'package:peertube/routes/explore/explore.dart';
import 'package:peertube/routes/library/library.dart';
import 'package:peertube/routes/login_screen.dart';
import 'package:peertube/routes/onboarding_screen.dart';
import 'package:peertube/routes/platform/platform.dart';
import 'package:peertube/routes/playlist/playlist.dart';
import 'package:peertube/routes/settings/settings.dart';
import 'package:peertube/routes/utils/utils.dart';
import 'package:peertube/routes/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final bool onboardingCompleted = ref.read(onboardingProvider);
  final int lastSection = ref.read(sharedUtilityProvider).lastSectionViewed;
  ref.watch(currentConnectedAccountProvider);
  String initialLocation;
  if (!onboardingCompleted) {
    initialLocation = '/onboarding';
  } else {
    switch (lastSection) {
      case 0:
        initialLocation = '/explore';
        break;
      case 1:
        initialLocation = '/library';
        break;
      case 2:
        initialLocation = '/platform';
        break;
      default:
        initialLocation = '/explore';
    }
  }
  return GoRouter(
    initialLocation: initialLocation,
    observers: [
      if (Sentry.isEnabled)
        SentryNavigatorObserver(enableAutoTransactions: false),
    ],
    routes: [
      GoRoute(
        path: '/onboarding',
        name: '/onboarding',
        builder: (_, _) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return ScaffoldWithNavbar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                name: '/explore',
                builder: (_, _) => const ExploreScreen(),
                routes: [
                  GoRoute(
                    path: 'filters/contents',
                    name: '/explore/filters/contents',
                    builder: (_, _) => const AllContentFiltersScreen(),
                  ),
                  GoRoute(
                    path: 'platforms',
                    name: '/explore/platforms',
                    builder: (_, _) => const PlatformJPTListScreen(),
                    routes: [
                      GoRoute(
                        path: 'add',
                        name: '/explore/platforms/add',
                        builder: (_, _) => const AddPlatformScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                name: '/library',
                builder: (_, _) => const LibraryScreen(),
                routes: [
                  GoRoute(
                    path: 'local-history',
                    name: '/library/local-history',
                    builder: (_, _) => const LocalHistoryScreen(),
                  ),
                  GoRoute(
                    path: 'my-history',
                    name: '/library/my-history',
                    builder: (_, _) => const MyHistoryScreen(),
                  ),
                  GoRoute(
                    path: 'playlists/:id',
                    name: '/library/playlists/:id',
                    builder: (_, _) => const WatchLaterScreen(),
                  ),
                  GoRoute(
                    path: 'my-subscriptions',
                    name: '/library/my-subscriptions',
                    builder: (_, _) => const ChannelSubscriptionsScreen(),
                  ),
                  GoRoute(
                    path: 'downloads',
                    name: 'downloads',
                    builder: (_, _) => const DownloadsScreen(),
                    routes: [
                      GoRoute(
                        path: 'video/:downloadId',
                        name: 'downloads/video/:downloadId',
                        pageBuilder: (context, state) {
                          final downloadId =
                              state.pathParameters['downloadId']!;
                          final start = state.uri.queryParameters['start'];
                          final end = state.uri.queryParameters['end'];
                          return CustomTransitionPage<void>(
                            key: state.pageKey,
                            child: VideoDownloadScreen(
                              downloadEntryId: int.parse(downloadId),
                              startTime: start == null
                                  ? null
                                  : int.parse(start),
                              endTime: end == null ? null : int.parse(end),
                            ),
                            transitionsBuilder: (_, animation, _, child) {
                              var begin = const Offset(0.0, 1.0);
                              var end = Offset.zero;
                              var tween = Tween(begin: begin, end: end);
                              var offsetAnimation = animation.drive(tween);
                              return SlideTransition(
                                position: offsetAnimation,
                                child: child,
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: '/',
                redirect: (context, state) {
                  if (state.fullPath == '/platform-loading') return null;
                  if (state.uri.queryParameters['host'] != null) {
                    return '/platform-loading?host=${state.uri.queryParameters['host']}&targetRoute=${state.uri.path}';
                  } else if (ref.read(currentPlatformProvider) != null) {
                    return state.fullPath == '/' ? '/platform' : null;
                  }
                  return '/no-platform';
                },
                routes: [
                  GoRoute(
                    path: 'platform',
                    name: 'platform',
                    builder: (_, _) => const PlatformHomeScreen(),
                  ),
                  GoRoute(
                    path: 'no-platform',
                    name: 'no-platform',
                    builder: (_, _) => const NoPlatformScreen(),
                  ),
                  GoRoute(
                    path: 'platform-loading',
                    name: 'platform-loading',
                    builder: (context, state) => PlatformLoadingScreen(
                      host: state.uri.queryParameters['host']!,
                      targetRoute: state.uri.queryParameters['targetRoute']!,
                    ),
                  ),
                  GoRoute(
                    path: 'openid-loading',
                    name: 'openid-loading',
                    builder: (context, state) => OpenIdLoadingScreen(
                      externalAuthToken:
                          state.uri.queryParameters['externalAuthToken']!,
                      username: state.uri.queryParameters['username']!,
                    ),
                  ),
                  GoRoute(
                    path: 'video/:uuid',
                    name: 'video/:uuid',
                    pageBuilder: (context, state) {
                      final video = ref.read(selectedVideoProvider);
                      final videoUuid = state.pathParameters['uuid']!;
                      final start = state.uri.queryParameters['start'];
                      final end = state.uri.queryParameters['end'];
                      return CustomTransitionPage<void>(
                        key: state.pageKey,
                        child: AdaptiveVideoScreen(
                          videoUuid: videoUuid,
                          url: state.uri.queryParameters['url'] == null
                              ? null
                              : Uri.parse(state.uri.queryParameters['url']!),
                          video: video?.uuid == videoUuid ? video : null,
                          startTime: start == null ? null : int.parse(start),
                          endTime: end == null ? null : int.parse(end),
                        ),
                        transitionsBuilder: (_, animation, _, child) {
                          var begin = const Offset(0.0, 1.0);
                          var end = Offset.zero;
                          var tween = Tween(begin: begin, end: end);
                          var offsetAnimation = animation.drive(tween);
                          return SlideTransition(
                            position: offsetAnimation,
                            child: child,
                          );
                        },
                      );
                    },
                  ),
                  GoRoute(
                    path: 'about',
                    name: 'about',
                    builder: (_, _) => const AboutPlatformScreen(),
                    routes: [
                      GoRoute(
                        path: 'features',
                        name: 'features',
                        builder: (_, _) => const PlatformFeaturesScreen(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'video-channel/:channelHandle',
                    name: 'video-channel/:channelHandle',
                    builder: (context, state) => VideoChannelScreen(
                      channelHandle: state.pathParameters['channelHandle']!,
                    ),
                  ),
                  GoRoute(
                    path: 'playlists/edit/:uuid',
                    name: 'playlists/edit/:uuid',
                    builder: (_, state) => PlaylistEditorScreen(
                      playlistUuid: state.pathParameters['uuid'],
                    ),
                  ),
                  GoRoute(
                    path: 'playlists/add',
                    name: 'playlists/add',
                    builder: (_, state) => PlaylistEditorScreen(),
                  ),
                  GoRoute(
                    path: 'playlists/:uuid',
                    name: 'playlists/:uuid',
                    builder: (_, state) => PlaylistScreen(
                      playlistUuid: state.pathParameters['uuid']!,
                    ),
                  ),
                  GoRoute(
                    path: 'accounts/:name',
                    name: 'accounts/:name',
                    builder: (context, state) =>
                        AccountScreen(name: state.pathParameters['name']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/creator',
                name: '/creator',
                builder: (_, _) {
                  return FutureBuilder(
                    future: ref.watch(currentConnectedAccountProvider.future),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done) {
                        return LoadingScreen();
                      }
                      final account = snapshot.data;
                      if (account == null) return CreatorLocalAccountScreen();
                      return account.isLocal
                          ? CreatorLocalAccountScreen()
                          : CreatorScreen();
                    },
                  );
                },
                routes: [
                  GoRoute(
                    path: 'videos',
                    name: 'videos',
                    builder: (_, _) => const LoadingScreen(),
                    routes: [
                      GoRoute(
                        path: 'create/preview',
                        name: 'create/preview',
                        builder: (_, _) => PreviewVideoScreen(),
                      ),
                      GoRoute(
                        path: 'create/publish/channel-selection',
                        name: 'create/publish/channel-selection',
                        builder: (_, _) => ChannelSelectionScreen(),
                      ),
                      GoRoute(
                        path: 'create/publish/:uploadId',
                        name: 'create/publish/:uploadId',
                        builder: (context, state) => PublishScreen(
                          uploadId: state.pathParameters['uploadId']!,
                        ),
                      ),
                      GoRoute(
                        path: 'create/manage/:uploadId',
                        name: 'create/manage/:uploadId',
                        builder: (context, state) => ManageUpload(
                          uploadId: state.pathParameters['uploadId']!,
                        ),
                      ),
                      GoRoute(
                        path: 'update/manage/:videoUuid',
                        name: 'update/manage/:videoUuid',
                        builder: (context, state) => UpdateVideoScreen(
                          videoUuid: state.pathParameters['videoUuid']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'video-channels',
                    name: 'video-channels',
                    builder: (_, _) => const MyChannelsScreen(),
                    routes: [
                      GoRoute(
                        path: 'manage/:channelHandle',
                        name: 'manage/:channelHandle',
                        builder: (context, state) => ManageChannelScreen(
                          channelHandle: state.pathParameters['channelHandle']!,
                        ),
                      ),
                      GoRoute(
                        path: 'manage/collaborators/:channelHandle',
                        name: 'manage/collaborators/:channelHandle',
                        builder: (context, state) => CollaboratorsScreen(
                          channelHandle: state.pathParameters['channelHandle']!,
                        ),
                      ),
                      GoRoute(
                        path: 'create/general',
                        name: 'create/general',
                        builder: (context, state) => CreateChannelScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/login',
        name: '/login',
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: '/settings',
        builder: (_, _) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'playback',
            name: '/settings/playback',
            builder: (_, _) => const VideoSettingsScreen(),
          ),
          GoRoute(
            path: 'profile',
            name: '/settings/profile',
            builder: (_, _) => const ProfileSettingsScreen(),
          ),
          GoRoute(
            path: 'connection',
            name: '/settings/connection',
            builder: (_, _) => const ConnectionSettingsScreen(),
          ),
          GoRoute(
            path: 'languages',
            name: '/settings/languages',
            builder: (_, _) => const ContentLanguageSettingsScreen(),
          ),
          GoRoute(
            path: 'preferences',
            name: '/settings/preferences',
            builder: (_, _) => const InterestsScreen(),
          ),
          GoRoute(
            path: 'advanced',
            name: '/settings/advanced',
            builder: (_, _) => const AdvancedSettingsScreen(),
          ),
          GoRoute(
            path: 'bug-report',
            name: '/settings/bug-report',
            builder: (_, _) => const ReportBugScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/report',
        name: '/report',
        builder: (context, state) => Container(),
        routes: [
          GoRoute(
            path: 'videos/:uuid',
            name: '/report/videos/:uuid',
            builder: (context, state) => ReportAbuseScreen(
              reportId: int.parse(state.pathParameters['uuid']!),
              reportType: ReportType.video,
              host: state.uri.queryParameters['host']!,
            ),
          ),
          GoRoute(
            path: 'comments/:id',
            name: '/report/comments/:id',
            builder: (context, state) => ReportAbuseScreen(
              reportId: int.parse(state.pathParameters['id']!),
              reportType: ReportType.comment,
              videoId: int.parse(state.uri.queryParameters['videoId']!),
              host: state.uri.queryParameters['host']!,
            ),
          ),
          GoRoute(
            path: 'accounts/:id',
            name: '/report/accounts/:id',
            builder: (context, state) => ReportAbuseScreen(
              reportId: int.parse(state.pathParameters['id']!),
              reportType: ReportType.account,
              accountName: state.uri.queryParameters['accountName']!,
              host: state.uri.queryParameters['host']!,
            ),
          ),
          GoRoute(
            path: 'confirmation',
            name: '/report/confirmation',
            builder: (context, state) => const ConfirmationScreen(),
          ),
        ],
      ),
    ],
  );
}
