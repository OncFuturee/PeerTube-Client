import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/shared/themes/peertube_theme.dart';
import 'package:peertube/shared/themes/theme_provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class LoadingScreen extends ConsumerWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('PeerTube')),

        body: Center(child: CircularProgressIndicator()),
      ),
      debugShowCheckedModeBanner: false,
      theme: PeerTubeTheme.getThemeData(Brightness.light),
      darkTheme: PeerTubeTheme.getThemeData(Brightness.dark),
      themeMode: ref.watch(myThemeProvider),
      navigatorObservers: [
        if (Sentry.isEnabled)
          SentryNavigatorObserver(enableAutoTransactions: false),
      ],
    );
  }
}
