import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/shared.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class PlatformLoadingScreen extends ConsumerStatefulWidget {
  final String host;
  final String targetRoute;
  const PlatformLoadingScreen({
    super.key,
    required this.host,
    required this.targetRoute,
  });

  @override
  ConsumerState<PlatformLoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends ConsumerState<PlatformLoadingScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      bool success = false;

      while (mounted) {
        final result = ref.read(currentConnectedAccountProvider);

        if (result is AsyncData) {
          final account = result.value;
          success = await ref
              .read(currentPlatformProvider.notifier)
              .updateCurrentPlatform(host: widget.host, nextAccount: account!);
          break;
        } else if (result is AsyncError) {
          success = false;
          break;
        }

        await Future.delayed(const Duration(milliseconds: 100));
      }

      if (mounted) {
        if (success) {
          GoRouter.of(context).pushReplacement(widget.targetRoute);
        } else {
          GoRouter.of(context).go('/no-platform');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Center(child: CircularProgressIndicator())),
      navigatorObservers: [
        if (Sentry.isEnabled)
          SentryNavigatorObserver(enableAutoTransactions: false),
      ],
    );
  }
}
