import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/history/platform_history_providers.dart';
import 'package:peertube/features/platform/history/widgets/platform_history_carousel_item.dart';
import 'package:peertube/features/platform/history/widgets/platform_history_modal.dart';
import 'package:peertube/features/platform/platform_miniature.dart';
import 'package:peertube/shared/shared.dart';

class PlatformHistoryCarousel extends ConsumerWidget {
  const PlatformHistoryCarousel({super.key, this.onChange});

  final ValueChanged<String>? onChange;

  @override
  Widget build(context, ref) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 58,
      child: AsyncValueWidget(
        value: ref.watch(platformHistoryProvider),
        dataBuilder: (platforms) {
          if (platforms.isEmpty) return SizedBox.shrink();

          final currentPlatform = platforms.firstWhereOrNull(
            (platform) =>
                platform.host ==
                ref.watch(currentPlatformNonNullableProvider).host,
          );

          return ListView(
            scrollDirection: Axis.horizontal,
            children: [
              if (currentPlatform != null)
                PlatformHistoryCarouselItem(
                  host: currentPlatform.host,
                  name: currentPlatform.name,
                  isCurrentPlatform: true,
                  bookmarked: currentPlatform.bookmarked,
                  avatarUrl: currentPlatform.avatarUrl,
                  onTap: () {},
                  onLongPress: () {},
                  onTapHint: t(context)!.pin,
                ),
              ...platforms.map((platform) {
                if (platform.host != currentPlatform?.host) {
                  return Opacity(
                    opacity: 0.6,
                    child: PlatformHistoryCarouselItem(
                      host: platform.host,
                      name: platform.name,
                      isCurrentPlatform: false,
                      bookmarked: platform.bookmarked,
                      avatarUrl: platform.avatarUrl,
                      onTapHint: t(
                        context,
                      )!.switchToPlatformInstanceName(platform.name),
                      onTap: () => ref
                          .read(currentConnectedAccountProvider)
                          .maybeWhen(
                            data: (account) async {
                              final success = await ref
                                  .read(currentPlatformProvider.notifier)
                                  .updateCurrentPlatform(
                                    host: platform.host,
                                    lastAccount: account,
                                    nextAccount: account,
                                  );
                              if (onChange != null) {
                                onChange!(platform.host);
                              }
                              if (context.mounted) {
                                if (success) {
                                  ref.invalidate(platformHistoryProvider);
                                  GoRouter.of(context).pushReplacement('/');
                                } else {
                                  await showPlatformNotRespondingDialog(
                                    context,
                                    platform.name,
                                  );
                                }
                              }
                            },
                            orElse: () => false,
                          ),
                      onLongPress: () {},
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }),
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox(
                  height: 50,
                  width: 50,
                  child: IconButton(
                    style: ButtonStyle(
                      side: WidgetStateProperty.all(
                        BorderSide(
                          color: colorScheme.surfaceContainerHighest,
                          width: 2,
                        ),
                      ),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    onPressed: () async {
                      bool showPlatforms = false;

                      final account = await ref.read(
                        currentConnectedAccountProvider.future,
                      );
                      if (account.isLocal) {
                        showPlatforms = true;
                      } else {
                        final config = await ref.read(
                          configServerProvider(host: account.host).future,
                        );
                        showPlatforms = config.search.remoteUri.users;
                      }
                      if (context.mounted) {
                        showPlatforms
                            ? GoRouter.of(context).push('/explore/platforms')
                            : showDialog(
                                context: context,
                                builder: (context) => TitleContentDialog(
                                  title: t(context)!.unauthorizedAction,
                                  content: t(
                                    context,
                                  )!.platformDoesNotAllowRemoteContent,
                                  secondContent: t(
                                    context,
                                  )!.pleaseContactYourPlatformAdministrator,
                                ),
                              );
                      }
                    },
                    icon: Icon(
                      semanticLabel: t(context)!.addAPlatform,
                      LucideIcons.plus,
                      size: 24.0,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return const PlatformHistoryModal();
                  },
                ),
                icon: Icon(
                  semanticLabel: t(context)!.showFullHistory,
                  LucideIcons.moreVertical,
                  size: 24.0,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
