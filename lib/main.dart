import 'dart:io';

import 'package:accessibility_tools/accessibility_tools.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:logging/logging.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/l10n/app_localizations.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sentry_logging/sentry_logging.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService().initialize();
  kDebugMode || Environment.instance.buildType == BuildType.fdroid
      ? await _runApp()
      : await SentryFlutter.init((options) {
          options
            ..dsn = Environment.instance.sentryDSN
            ..environment = Environment.instance.envName
            ..addIntegration(
              LoggingIntegration(
                minEventLevel: CustomLogger.fromInt(
                  Environment.instance.logLevel,
                ),
              ),
            );
        }, appRunner: _runApp);
}

Future<void> _runApp() async {
  Logger.root.level = CustomLogger.fromInt(Environment.instance.logLevel);

  if (kDebugMode) {
    Logger.root.onRecord.listen((record) {
      debugPrint('${record.level.name}: ${record.time}: ${record.message}');
    });
  }

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  // DatabaseHelper.removeDatabase();
  final db = await DatabaseHelper.initializeDatabase();

  const app = MyApp();

  runApp(
    ProviderScope(
      overrides: <Override>[
        sharedPreferencesProvider.overrideWithValue(prefs),
        databaseProvider.overrideWithValue(db),
      ],
      // observers: [MyProviderObserver()],
      child: Sentry.isEnabled == false
          ? app
          : DefaultAssetBundle(bundle: SentryAssetBundle(), child: app),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  late PlatformHistoryElementSQL? lastPlatform;
  bool _loading = true;

  @override
  Widget build(BuildContext context) {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    if (_loading) {
      return const LoadingScreen();
    }

    return MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: ref.watch(myLocaleProvider),
      title: 'PeerTube Mobile',
      debugShowCheckedModeBanner: false,
      // showSemanticsDebugger: true,
      builder: (context, child) =>
          AccessibilityTools(logLevel: LogLevel.warning, child: child),
      theme: PeerTubeTheme.getThemeData(Brightness.light),
      darkTheme: PeerTubeTheme.getThemeData(Brightness.dark),
      themeMode: ref.watch(myThemeProvider),
      routerConfig: ref.watch(goRouterProvider),
      scaffoldMessengerKey: scaffoldMessengerKey,
    );
  }

  Future<void> clearStorage() async {
    await ref.watch(flutterSecureStorageProvider).deleteAll();
    await ref.watch(sharedPreferencesProvider).clear();
  }

  void _startLoadLastPlatform() async {
    setState(() {
      _loading = true;
    });

    final connectivity = await ref.read(connectivityChangesProvider.future);
    if (connectivity.isOnline) {
      await loadLastPlatform();
    }
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void didChangeDependencies() {
    // clearStorage();
    _startLoadLastPlatform();
    _checkDeviceVersion();
    ref.read(videoManageServiceProvider).pauseAllInProgressUploads();
    super.didChangeDependencies();
  }

  Future<void> loadLastPlatform() async {
    final account = await ref.read(currentConnectedAccountProvider.future);

    await ref
        .read(currentPlatformProvider.notifier)
        .loadLastPlatform(nextAccount: account);
  }

  void _checkDeviceVersion() async {
    if (!mounted) return;

    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      final version = androidInfo.version.release;
      if (version.compareTo(ANDROID_MIN_VERSION) < 0) {
        ref.read(invalidVersionProvider.notifier).update((_) => true);
      }
    } else if (Platform.isIOS) {
      final iosInfo = await DeviceInfoPlugin().iosInfo;
      final version = iosInfo.systemVersion;
      if (version.compareTo(IOS_MIN_VERSION) < 0) {
        ref.read(invalidVersionProvider.notifier).update((_) => true);
      }
    }
  }
}

final invalidVersionProvider = StateProvider<bool>((ref) {
  return false;
}, name: 'invalidVersionProvider');
