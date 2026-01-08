import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/shared/shared.dart';

class OpenIdLoadingScreen extends ConsumerStatefulWidget {
  final String externalAuthToken;
  final String username;

  const OpenIdLoadingScreen({
    super.key,
    required this.externalAuthToken,
    required this.username,
  });

  @override
  ConsumerState<OpenIdLoadingScreen> createState() =>
      _OpenIdLoadingScreenState();
}

class _OpenIdLoadingScreenState extends ConsumerState<OpenIdLoadingScreen> {
  bool _isProcessing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _processAuthentication();
    });
  }

  Future<void> _processAuthentication() async {
    if (_isProcessing || !mounted) return;

    setState(() {
      _isProcessing = true;
      _errorMessage = null;
    });

    try {
      final host = ref.read(currentPlatformNonNullableProvider).host;
      final config = await ref.read(configServerProvider(host: host).future);
      // await Future.delayed(const Duration(seconds: 101));
      await ref
          .read(authServiceProvider)
          .loginExternalAuth(
            username: widget.username,
            externalAuthToken: widget.externalAuthToken,
            host: host,
            config: config,
            forceReconnect: ref.read(forceReconnectProvider) != null,
          );
      ref.read(forceReconnectProvider.notifier).update((state) => null);

      if (!mounted) return;
      GoRouter.of(context).go('/');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_errorMessage == null) ...[
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    t(context)!.loginInProgress,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ] else ...[
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    t(context)!.error(''),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _errorMessage!,
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  TextButton(
                    onPressed: () {
                      if (mounted) {
                        context.go('/');
                      }
                    },
                    child: Text(t(context)!.back),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
