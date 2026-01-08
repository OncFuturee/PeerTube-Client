import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/features/video/subscription/subscription_providers.dart';
import 'package:peertube/shared/shared.dart';

class SubscribeButton extends ConsumerStatefulWidget {
  final String subscriptionId;
  final bool initialSubscribed;
  final bool useElevatedButton;

  const SubscribeButton({
    super.key,
    required this.subscriptionId,
    this.initialSubscribed = false,
    this.useElevatedButton = false,
  });

  @override
  ConsumerState<SubscribeButton> createState() => _SubscribeButtonState();
}

class _SubscribeButtonState extends ConsumerState<SubscribeButton> {
  late bool _isSubscribed;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isSubscribed = widget.initialSubscribed;
  }

  Future<void> _toggleSubscription() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final notifier = ref.read(asyncSubscriptionProvider.notifier);

      _isSubscribed
          ? await notifier.deleteSubscription(widget.subscriptionId)
          : await notifier.addSubscription(widget.subscriptionId);

      setState(() => _isSubscribed = !_isSubscribed);
    } catch (e) {
      _showErrorSnackbar();
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showErrorSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isSubscribed
              ? t(context)!.failedToUnsubscribe
              : t(context)!.failedToSubscribe,
        ),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = _isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Text(_isSubscribed ? t(context)!.unsubscribe : t(context)!.subscribe);

    return widget.useElevatedButton
        ? CustomElevatedButton(
            onPressed: () => _isLoading ? null : _toggleSubscription(),
            child: child,
          )
        : TextButton(
            onPressed: _isLoading ? null : _toggleSubscription,
            child: child,
          );
  }
}
