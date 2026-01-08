import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';

class CustomBottomSheetMenuButton extends ConsumerWidget {
  final Widget? icon;
  final double? iconSize;
  final Color? iconColor;
  final EdgeInsetsGeometry padding;

  final List<Widget> listTiles;

  final VoidCallback? onSheetClosed;

  const CustomBottomSheetMenuButton({
    super.key,
    required this.listTiles,
    this.icon,
    this.iconSize,
    this.iconColor,
    this.padding = const EdgeInsets.all(0.0),
    this.onSheetClosed,
  });

  void _showBottomSheet(BuildContext context, WidgetRef ref) {
    final miniPlayerState = ref.watch(isMiniPlayerVisibleProvider);
    if (miniPlayerState != MiniPlayerState.hidden) {
      ref
          .read(isMiniPlayerVisibleProvider.notifier)
          .update((_) => MiniPlayerState.hidden);
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) {
              return;
            }
            onSheetClosed?.call();
            if (context.mounted && Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [...listTiles, const SizedBox(height: 16.0)],
            ),
          ),
        );
      },
    ).whenComplete(() {
      if (miniPlayerState != MiniPlayerState.hidden && context.mounted) {
        ref
            .read(isMiniPlayerVisibleProvider.notifier)
            .update((_) => miniPlayerState);
      }
      onSheetClosed?.call();
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: padding,
      child: IconButton(
        icon: icon ?? const Icon(Icons.more_vert),
        iconSize: iconSize,
        color: iconColor,
        onPressed: () => _showBottomSheet(context, ref),
      ),
    );
  }
}
