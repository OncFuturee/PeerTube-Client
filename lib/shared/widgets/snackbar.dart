import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/utils/utils.dart';

enum SnackbarPosition { top, bottom }

class CustomSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    required bool isSuccess,
    SnackbarPosition position = SnackbarPosition.bottom,
    Duration duration = const Duration(seconds: 3),
    Widget? trailing,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(
            isSuccess ? LucideIcons.check : LucideIcons.x,
            color: isSuccess ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isSuccess ? t(context)!.success : t(context)!.errorWord,
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(message, softWrap: true),
              ],
            ),
          ),
          trailing ??
              IconButton(
                icon: Icon(LucideIcons.x, color: colorScheme.onSurface),
                onPressed: () {
                  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
                },
              ),
        ],
      ),
      dismissDirection: DismissDirection.horizontal,
      margin: position == SnackbarPosition.bottom
          ? const EdgeInsets.fromLTRB(16, 0, 16, 16)
          : const EdgeInsets.fromLTRB(16, 16, 16, 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

    scaffoldMessengerKey.currentState?.showSnackBar(snackBar);
  }

  static void showWithoutContext({
    required String message,
    required bool isSuccess,
    SnackbarPosition position = SnackbarPosition.bottom,
    Duration duration = const Duration(seconds: 3),
    Widget? trailing,
  }) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(
            isSuccess ? LucideIcons.check : LucideIcons.x,
            color: isSuccess ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(message, softWrap: true)),
          trailing ??
              IconButton(
                icon: Icon(LucideIcons.x),
                onPressed: () {
                  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
                },
              ),
        ],
      ),
      dismissDirection: DismissDirection.horizontal,
      margin: position == SnackbarPosition.bottom
          ? const EdgeInsets.fromLTRB(16, 0, 16, 16)
          : const EdgeInsets.fromLTRB(16, 16, 16, 0),
      duration: duration,
    );

    scaffoldMessengerKey.currentState?.showSnackBar(snackBar);
  }
}
