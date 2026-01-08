import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/notification/notification.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/download/downlad_list_tile.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/history/history_providers.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';
import 'package:peertube/features/video/playlist/playlist_checkbox.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/features/video/playlist/save_to_playlist.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/routes/router.dart';
import 'package:peertube/shared/shared.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

class VideoMiniature extends ConsumerWidget {
  final Video? video;
  final DownloadEntry? downloadEntry;
  final String host;
  final bool hasPadding;
  final bool isHorizontal;
  final bool showChannel;
  final bool isOnSepiaSearch;
  final bool showNotificationBubble;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final bool? preferAuthorDisplayName;

  const VideoMiniature({
    super.key,
    this.video,
    this.downloadEntry,
    required this.host,
    this.hasPadding = false,
    this.isHorizontal = false,
    this.showChannel = true,
    this.isOnSepiaSearch = false,
    this.showNotificationBubble = false,
    this.onTap,
    this.onDelete,
    this.preferAuthorDisplayName = true,
  }) : assert(
         video != null || downloadEntry != null,
         'Either video or downloadEntry must be provided',
       );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dynamic v = video ?? downloadEntry;
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: isHorizontal ? 200 : double.infinity,
      child: Semantics(
        label: t(context)!.videoItem,
        onTapHint: t(context)!.watchThisVideo,
        child: GestureDetector(
          onTap: () async {
            ref.invalidate(myPlaylistStateProvider);
            if (v is! DownloadEntry &&
                (isOnSepiaSearch ||
                    ref.watch(currentPlatformProvider) == null)) {
              final success = await ref
                  .read(currentPlatformProvider.notifier)
                  .loadPlatformFromLocalAccount(host);
              if (context.mounted) {
                if (success) {
                  if (v is Video) {
                    ref.read(selectedVideoProvider.notifier).update((_) => v);
                  }
                  GoRouter.of(context).push('/video/${v.uuid}');
                } else {
                  await showPlatformNotRespondingDialog(
                    context,
                    v.account.host,
                  );
                }
              }
            } else {
              if (context.mounted) {
                if (v is Video) {
                  ref.read(selectedVideoProvider.notifier).update((_) => v);
                  GoRouter.of(context).push('/video/${v.uuid}?url=${v.url}');
                } else {
                  GoRouter.of(context).push('/library/downloads/video/${v.id}');
                }
              }
            }

            if (onTap != null) onTap!();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: hasPadding ? 4.0 : 0),
            child: AsyncValueWidget(
              value: ref.watch(currentConnectedAccountProvider),
              dataBuilder: (account) => Stack(
                children: [
                  Column(
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          v is Video
                              ? CustomCachedNetworkImage(
                                  imageUrl: buildUri(
                                    host,
                                    v.previewPath ?? '',
                                  ).toString(),
                                  height: isHorizontal ? 98.0 : 220.0,
                                  width: double.infinity,
                                )
                              : Image.file(
                                  File(v.previewPath!),
                                  height: isHorizontal ? 98.0 : 220.0,
                                  width: double.infinity,
                                ),

                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 3.0,
                                horizontal: 8.0,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(5),
                                ),
                                color: colorScheme.surface.withValues(
                                  alpha: 0.8,
                                ),
                              ),
                              child: v.isLive
                                  ? Row(
                                      children: [
                                        Center(
                                          child: Container(
                                            width: 4,
                                            height: 4,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          t(context)!.live.toUpperCase(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      formatDuration(
                                        Duration(seconds: v.duration),
                                      ),
                                      semanticsLabel: Duration(
                                        seconds: v.duration,
                                      ).toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                    ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            child: Builder(
                              builder: (context) {
                                double? progressValue;

                                Widget buildProgressIndicator(double? value) {
                                  if (value != null && value > 0) {
                                    return SizedBox(
                                      width: isHorizontal
                                          ? 200.0
                                          : MediaQuery.of(context).size.width,
                                      child: LinearProgressIndicator(
                                        value: value,
                                        color: colorScheme.primary,
                                        backgroundColor: colorScheme
                                            .surfaceContainerHigh
                                            .withValues(alpha: 0.5),
                                      ),
                                    );
                                  }
                                  return const SizedBox.shrink();
                                }

                                if (account.isLocal) {
                                  return FutureBuilder<LocalHistoryElementSQL?>(
                                    future: ref
                                        .read(localAccountServiceProvider)
                                        .getHistoryElement(videoUuid: v.uuid),
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                              ConnectionState.waiting ||
                                          snapshot.hasError) {
                                        return const SizedBox.shrink();
                                      }
                                      final historyPosition =
                                          snapshot.data?.currentPosition ?? 0;
                                      progressValue = (v.duration > 0)
                                          ? historyPosition / v.duration
                                          : null;
                                      return buildProgressIndicator(
                                        progressValue,
                                      );
                                    },
                                  );
                                } else if (v is Video &&
                                    v.userHistory?.currentTime != null) {
                                  progressValue = (v.duration > 0)
                                      ? v.userHistory!.currentTime! / v.duration
                                      : null;
                                  return buildProgressIndicator(progressValue);
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 5.0,
                          left: 12.0,
                          right: 8.0,
                          bottom: 20.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if (!isHorizontal && showChannel)
                              Transform.translate(
                                offset: const Offset(0, -30.0),
                                child: AvatarBuilder(
                                  host: host,
                                  name: v.channel.displayName,
                                  actorImageList: v.channel.avatars.isNotEmpty
                                      ? v.channel.avatars
                                      : v.account.avatars,
                                  size: 50.0,
                                  isDark: true,
                                  borderWidth: 2.0,
                                  borderRadius: 4.0,
                                ),
                              ),
                            if (showNotificationBubble)
                              Transform.translate(
                                offset: const Offset(-12, 15.0),
                                child: NotificationBubble(
                                  offstage: ref
                                      .watch(
                                        notificationFromVideoSubscriptionProvider(
                                          v.id,
                                        ),
                                      )
                                      .isEmpty,
                                  key: Key(v.uuid),
                                  onVisibilityChanged: (value) {
                                    if (value) {
                                      ref
                                          .read(
                                            myNotificationsProvider.notifier,
                                          )
                                          .markAsRead(
                                            ref
                                                .read(
                                                  notificationFromVideoSubscriptionProvider(
                                                    v.id,
                                                  ),
                                                )
                                                .map((notif) => notif.id)
                                                .toList(),
                                          );
                                    }
                                  },
                                ),
                              ),
                            if (!isHorizontal) const SizedBox(width: 5.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  if (showChannel) ...[
                                    Flexible(
                                      child: Text(
                                        preferAuthorDisplayName == true &&
                                                !isOnSepiaSearch
                                            ? v.channel.displayName
                                            : v.channel.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: isHorizontal
                                            ? Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                    color:
                                                        colorScheme.onSecondary,
                                                  )
                                            : Theme.of(context)
                                                  .textTheme
                                                  .displayLarge!
                                                  .copyWith(
                                                    color:
                                                        colorScheme.onSecondary,
                                                  ),
                                      ),
                                    ),
                                    if (isOnSepiaSearch)
                                      Flexible(
                                        child: Text(
                                          t(
                                            context,
                                          )!.onHostPlatform(v.channel.host),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                color: colorScheme.onTertiary,
                                              ),
                                        ),
                                      ),
                                    const SizedBox(height: 5.0),
                                  ],
                                  Flexible(
                                    child: Text(
                                      v.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: isHorizontal
                                          ? Theme.of(
                                              context,
                                            ).textTheme.headlineMedium
                                          : Theme.of(
                                              context,
                                            ).textTheme.displayLarge!.copyWith(
                                              fontFamily: 'Proza Libre',
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 5.0),
                                  Flexible(
                                    child: Text(
                                      v.isLive
                                          ? t(context)!.totalViewers(
                                              NumberFormat.decimalPattern(
                                                ref
                                                    .watch(myLocaleProvider)
                                                    .countryCode,
                                              ).format(v.viewers ?? 0),
                                            )
                                          : '${timeago(v.publishedAt, context)} • ${t(context)!.totalViews(NumberFormat.decimalPattern(ref.watch(myLocaleProvider).languageCode).format(v.views))}',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: isHorizontal
                                          ? Theme.of(
                                              context,
                                            ).textTheme.displaySmall!.copyWith(
                                              color: colorScheme.onTertiary,
                                            )
                                          : Theme.of(
                                              context,
                                            ).textTheme.displayMedium!.copyWith(
                                              color: colorScheme.onTertiary,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!isHorizontal)
                              CustomBottomSheetMenuButton(
                                listTiles: [
                                  if (GoRouterState.of(
                                        context,
                                      ).uri.toString() ==
                                      '/library/my-history')
                                    ListTile(
                                      leading: const Icon(LucideIcons.trash),
                                      title: Text(
                                        t(context)!.deleteFromHistory,
                                      ),
                                      onTap: () {
                                        Navigator.pop(context);
                                        ref
                                            .read(historyDatasourceProvider)
                                            .deleteHistoryElement(v.id);
                                        onDelete?.call();
                                      },
                                    ),
                                  if (v is DownloadEntry)
                                    ListTile(
                                      leading: const Icon(LucideIcons.trash),
                                      title: Text(t(context)!.delete),
                                      onTap: () {
                                        Navigator.pop(context);
                                        ref
                                            .read(
                                              downloadEntriesProvider.notifier,
                                            )
                                            .deleteDownload(v.id!)
                                            .then((_) {
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'Deleted ${v.name}',
                                                    ),
                                                  ),
                                                );
                                              }
                                            });
                                      },
                                    ),
                                  if (v is Video) ...[
                                    DownloadListTile(
                                      video: v,
                                      account: account,
                                      isOnSepiaSearch: isOnSepiaSearch,
                                    ),
                                    account.isLocal
                                        ? WatchLaterCheckboxListTile(
                                            host: v.account.host,
                                            video: v,
                                          )
                                        : ListTile(
                                            leading: const Icon(
                                              LucideIcons.listPlus,
                                            ),
                                            title: Text(
                                              t(context)!.saveToPlaylist,
                                            ),
                                            onTap: () {
                                              if (!account.isLocal) {
                                                Navigator.pop(context);
                                                final miniPlayerState = ref.read(
                                                  isMiniPlayerVisibleProvider,
                                                );
                                                if (miniPlayerState !=
                                                    MiniPlayerState.hidden) {
                                                  ref
                                                      .read(
                                                        isMiniPlayerVisibleProvider
                                                            .notifier,
                                                      )
                                                      .update(
                                                        (_) => MiniPlayerState
                                                            .hidden,
                                                      );
                                                }
                                                handleSaveToPlaylist(
                                                  context,
                                                  videoUuid: v.uuid,
                                                ).then((_) {
                                                  if (miniPlayerState !=
                                                      MiniPlayerState.hidden) {
                                                    ref
                                                        .read(
                                                          isMiniPlayerVisibleProvider
                                                              .notifier,
                                                        )
                                                        .update(
                                                          (_) =>
                                                              miniPlayerState,
                                                        );
                                                  }
                                                });
                                              }
                                            },
                                          ),
                                    if (account.isLocal ||
                                        GoRouterState.of(
                                              context,
                                            ).uri.toString() !=
                                            '/explore')
                                      ListTile(
                                        leading: const Icon(LucideIcons.flag),
                                        title: Text(t(context)!.report),
                                        onTap: () {
                                          Navigator.pop(context);
                                          ref
                                              .read(
                                                selectedVideoProvider.notifier,
                                              )
                                              .update((_) => v);
                                          GoRouter.of(context).push(
                                            '/report/videos/${v.id}?host=${v.account.host}',
                                          );
                                        },
                                      ),
                                  ],
                                  ListTile(
                                    leading: const Icon(LucideIcons.share2),
                                    title: Text(t(context)!.share),
                                    onTap: () {
                                      Navigator.pop(context);
                                      SharePlus.instance.share(
                                        ShareParams(
                                          uri: v is Video
                                              ? buildUri(
                                                  v.account.host,
                                                  '/w/${v.shortUUID}',
                                                )
                                              : Uri.parse(
                                                  v.url?.toString() ?? '',
                                                ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (!isHorizontal && showChannel)
                    Positioned(
                      top: 190,
                      left: 10,
                      child: Semantics(
                        label: t(context)!.channelName,
                        onTapHint: t(context)!.navigateToChannel,
                        child: GestureDetector(
                          onTap: () async {
                            if (isOnSepiaSearch ||
                                ref.watch(currentPlatformProvider) == null) {
                              final success = await ref
                                  .read(currentPlatformProvider.notifier)
                                  .loadPlatformFromLocalAccount(host);
                              if (context.mounted) {
                                if (success) {
                                  GoRouter.of(context).push(
                                    '/video-channel/${v.channel.name}@${v.channel.host}',
                                  );
                                } else {
                                  await showPlatformNotRespondingDialog(
                                    context,
                                    v.account.host,
                                  );
                                }
                              }
                            } else {
                              ref
                                  .read(goRouterProvider)
                                  .push(
                                    '/video-channel/${v.channel.name}@${v.channel.host}',
                                  );
                            }
                          },
                          child: Container(
                            width: 60.0,
                            height: 60.0,
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VideoMiniatureListShimmer extends StatelessWidget {
  final bool isHorizontal;
  final int itemCount;

  const VideoMiniatureListShimmer({
    super.key,
    this.isHorizontal = false,
    this.itemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final baseColor = colorScheme.surfaceContainerHighest;
    final highlightColor = colorScheme.secondaryContainer;

    if (isHorizontal) {
      return Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Row(
          children: List.generate(
            itemCount,
            (index) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 192,
                    height: 98,
                    decoration: BoxDecoration(color: baseColor),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 160,
                    height: 14,
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 100,
                    height: 14,
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Column(
        children: List.generate(
          itemCount,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(color: baseColor),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 16,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 200,
                  height: 16,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
