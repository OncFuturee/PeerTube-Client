// Portions of this file are from Lichess Mobile
// Copyright (c) 2022-2023 Lichess Mobile contributors
// Upstream:  https://github.com/lichess-org/mobile/blob/main/lib/src/widgets/feedback.dart
// Source revision: 754678ef54d23cf883c6f45475510aa05cb66973

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/network/network.dart';
import 'package:peertube/shared/utils/utils.dart';

class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivity = ref.watch(connectivityChangesProvider);
    final theme = Theme.of(context);
    return connectivity.when(
      data: (data) {
        if (data.isOnline) {
          return const SizedBox.shrink();
        }
        return Container(
          height: 40,
          color: theme.colorScheme.tertiaryContainer,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Icon(
                  LucideIcons.alertOctagon,
                  color: theme.colorScheme.onSecondary,
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    t(context)!.noInternetConnection,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: theme.colorScheme.onSecondary),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (error, stack) => const SizedBox.shrink(),
    );
  }
}
