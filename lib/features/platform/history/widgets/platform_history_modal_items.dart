import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/platform/history/platform_history_model.dart';
import 'package:peertube/features/platform/history/platform_history_providers.dart';
import 'package:peertube/shared/shared.dart';

class PlatformHistoryModalItem extends ConsumerWidget {
  final PlatformHistoryElementSQL platform;
  final bool isCurrentPlatform;
  final VoidCallback onTap;
  final VoidCallback? onDeleted;

  const PlatformHistoryModalItem({
    super.key,
    required this.platform,
    this.isCurrentPlatform = false,
    required this.onTap,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: isCurrentPlatform
            ? colorScheme.surfaceContainerHigh
            : Colors.transparent,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(50.0),
          bottomRight: Radius.circular(50.0),
        ),
      ),
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        isThreeLine: true,
        leading: Container(
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color: isCurrentPlatform
                  ? colorScheme.primary
                  : Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: SizedBox(
            height: 54,
            width: 54,
            child: AvatarBuilder(
              name: platform.name,
              host: platform.host,
              avatarUrl: platform.avatarUrl,
              size: 54,
              borderRadius: 16,
              borderWidth: 3,
              borderColor: isCurrentPlatform
                  ? colorScheme.surfaceContainerHigh
                  : null,
            ),
          ),
        ),
        title: Text(
          platform.name,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        subtitle: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  platform.host.toString(),
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    color: colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      isCurrentPlatform
                          ? LucideIcons.rocket
                          : LucideIcons.history,
                      size: 18,
                      color: colorScheme.onSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isCurrentPlatform
                          ? t(context)!.runningPlatform
                          : timeago(platform.lastAccess, context),
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(color: colorScheme.onSecondary),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
        trailing: CustomPopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'delete':
                final confirmed = await showDeleteConfirmationDialog(
                  context,
                  ref,
                  platform.name,
                );
                if (confirmed == true) {
                  ref.read(platformHistoryProvider.notifier).delete(platform);
                }
                break;
              case 'pin':
                platform.bookmarked
                    ? ref
                          .read(platformHistoryProvider.notifier)
                          .removeBookmark(platform)
                    : ref
                          .read(platformHistoryProvider.notifier)
                          .addBookmark(platform);
                break;
            }
          },
          itemBuilder: (context) => [
            if (!isCurrentPlatform)
              PopupMenuItem<String>(
                value: 'delete',
                child: ListTile(
                  leading: const Icon(LucideIcons.trash2),
                  title: Text(t(context)!.delete),
                ),
              ),
            PopupMenuItem<String>(
              value: 'pin',
              child: ListTile(
                leading: Icon(
                  platform.bookmarked ? LucideIcons.pinOff : LucideIcons.pin,
                ),
                title: Text(
                  platform.bookmarked ? t(context)!.unpin : t(context)!.pin,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool?> showDeleteConfirmationDialog(
    BuildContext context,
    WidgetRef ref,
    String platformName,
  ) async {
    if (ref.read(showDialogRemovePlatformProvider) == false) return true;
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: t(context)!.confirmation,
          textContent: t(context)!.platformDeletionConfirmation(platformName),
          cancelText: t(context)!.platformKeepItInMyList,
          confirmText: t(context)!.platformRemove,
          showAgain: ref.read(showDialogRemovePlatformProvider),
          onShowAgain: (value) => ref
              .read(showDialogRemovePlatformProvider.notifier)
              .update((_) => value ?? true),
        );
      },
    );
  }
}
