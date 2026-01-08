import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform_miniature.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/router.dart';
import 'package:peertube/shared/shared.dart';
import 'package:share_plus/share_plus.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.downloads),
        actions: const [AccountAction()],
      ),
      body: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) {
          final downloadEntries = ref.watch(
            downloadEntriesProvider.select((entries) {
              return entries.values
                  .where((entry) => entry.accountId == account.id)
                  .toList();
            }),
          );
          return ListView.builder(
            itemCount: downloadEntries.length,
            itemBuilder: (context, index) {
              final entry = downloadEntries[index];
              return ListTile(
                contentPadding: const EdgeInsets.all(0),
                onTap: () async {
                  switch (entry.status) {
                    case DownloadStatus.inProgress:
                      showDialog(
                        context: context,
                        builder: (context) => CustomAlertDialog(
                          title: 'Download in progress...',
                          textContent: 'The download is currently in progress.',
                          secondContent: 'Do you want to cancel this download?',
                          confirmText: 'Cancel download',
                          onConfirm: () => ref
                              .read(downloadEntriesProvider.notifier)
                              .cancelDownload(id: entry.id!),
                        ),
                      );
                      return;
                    case DownloadStatus.failed:
                      showDialog(
                        context: context,
                        builder: (context) => CustomAlertDialog(
                          title: 'Download failed',
                          textContent:
                              'The download has failed. Please try again.',
                          confirmText: 'Retry',
                          shouldPopOnConfirm: false,
                          onConfirm: () async {
                            try {
                              await ref.watch(
                                configServerProvider(host: entry.host).future,
                              );
                            } on PlatformUnreachableException {
                              if (context.mounted) {
                                await showPlatformNotRespondingDialog(
                                  context,
                                  entry.host,
                                );
                              }
                              return;
                            }

                            final videoDetails = await ref
                                .read(videoDatasourceProvider)
                                .fetchVideoFromHost(
                                  videoUuid: entry.uuid,
                                  host: entry.host,
                                );
                            if (context.mounted) {
                              final router = ref.read(goRouterProvider);
                              Navigator.pop(context);

                              showDialog(
                                context: context,
                                builder: (context) => VideoDownloadModal(
                                  videoDetails: videoDetails,
                                  account: account,
                                  onDownloadStarted: () => CustomSnackbar.show(
                                    context,
                                    isSuccess: true,
                                    message: t(context)!.downloading,
                                    trailing: UnderlinedTextButton(
                                      onPressed: () =>
                                          router.push('/library/downloads'),
                                      text: t(context)!.show,
                                      textStyle: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!,
                                      alignment: Alignment.center,
                                    ),
                                  ),
                                  useVideoHost: true,
                                ),
                              );
                            }
                          },
                        ),
                      );
                      return;
                    case DownloadStatus.completed:
                      if (entry.audioOnly) {
                        GoRouter.of(
                          context,
                        ).push('/library/downloads/video/${entry.id}');
                        return;
                      }

                      final data = await ref.watch(
                        connectivityChangesProvider.future,
                      );
                      if (data.isOnline) {
                        if (ref.read(currentPlatformProvider)?.host !=
                            entry.host) {
                          await ref
                              .read(currentPlatformProvider.notifier)
                              .loadPlatformFromLocalAccount(entry.host);
                        }
                        if (context.mounted) {
                          GoRouter.of(context).push('/video/${entry.uuid}');
                        }
                      } else if (context.mounted) {
                        GoRouter.of(
                          context,
                        ).push('/library/downloads/video/${entry.id}');
                      }
                    default:
                      return;
                  }
                },
                title: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            Image.file(File(entry.previewPath!), width: 160.0),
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
                                child: Text(
                                  formatDuration(
                                    Duration(seconds: entry.duration),
                                  ),
                                  semanticsLabel: Duration(
                                    seconds: entry.duration,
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
                            if (entry.status == DownloadStatus.inProgress)
                              Positioned.fill(
                                child: Container(
                                  color: colorScheme.secondary.withValues(
                                    alpha: 0.8,
                                  ),
                                  child: Center(
                                    child: ref
                                        .watch(
                                          streamDownloadProgressProvider(
                                            downloadId: entry.id!,
                                          ),
                                        )
                                        .when(
                                          data: (progress) {
                                            return Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                ShaderMask(
                                                  shaderCallback: (Rect bounds) {
                                                    return LinearGradient(
                                                      begin:
                                                          Alignment.topCenter,
                                                      end: Alignment
                                                          .bottomCenter,
                                                      stops: [
                                                        progress,
                                                        progress,
                                                      ],
                                                      colors: [
                                                        colorScheme.primary,
                                                        colorScheme
                                                            .secondaryContainer,
                                                      ],
                                                    ).createShader(bounds);
                                                  },
                                                  child: Icon(
                                                    LucideIcons.download,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                CircularProgressIndicator(
                                                  value: progress,
                                                  strokeWidth: 3.0,
                                                  strokeCap: StrokeCap.round,
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                        Color
                                                      >(colorScheme.primary),
                                                  backgroundColor: colorScheme
                                                      .secondaryContainer,
                                                ),
                                              ],
                                            );
                                          },
                                          loading: () =>
                                              const CircularProgressIndicator(),
                                          error: (error, stack) =>
                                              SizedBox.shrink(),
                                        ),
                                  ),
                                ),
                              ),
                            if (entry.status == DownloadStatus.failed)
                              Positioned.fill(
                                child: Container(
                                  color: colorScheme.secondary.withValues(
                                    alpha: 0.8,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      LucideIcons.alertCircle,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.0),
                      SizedBox(
                        width: MediaQuery.of(context).size.width - 184,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.name,
                                    style: textTheme.headlineMedium,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                CustomBottomSheetMenuButton(
                                  iconSize: 18,
                                  listTiles: [
                                    entry.status == DownloadStatus.inProgress
                                        ? ListTile(
                                            leading: const Icon(
                                              LucideIcons.xCircle,
                                            ),
                                            title: Text('Cancel download'),
                                            onTap: () {
                                              Navigator.pop(context);
                                              ref
                                                  .read(
                                                    downloadEntriesProvider
                                                        .notifier,
                                                  )
                                                  .cancelDownload(
                                                    id: entry.id!,
                                                  );
                                            },
                                          )
                                        : ListTile(
                                            leading: const Icon(
                                              LucideIcons.trash,
                                            ),
                                            title: Text(
                                              t(context)!.deleteFromDownloads,
                                            ),
                                            onTap: () {
                                              Navigator.pop(context);
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    DeleteVideoDownloadModal(
                                                      downloadId: entry.id!,
                                                    ),
                                              );
                                            },
                                          ),
                                    ListTile(
                                      leading: const Icon(LucideIcons.share2),
                                      title: Text(t(context)!.share),
                                      onTap: () {
                                        Navigator.pop(context);
                                        SharePlus.instance.share(
                                          ShareParams(
                                            uri: buildUri(
                                              entry.url!.host,
                                              '/w/${entry.shortUUID}',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                if (entry.status ==
                                    DownloadStatus.completed) ...[
                                  Icon(LucideIcons.checkCircle, size: 12),
                                  SizedBox(width: 4),
                                ],
                                Text(
                                  entry.channelName,
                                  style: textTheme.displaySmall!.copyWith(
                                    color: colorScheme.onSecondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            Text(
                              entry.status == DownloadStatus.inProgress
                                  ? ref
                                        .watch(
                                          streamDownloadProgressProvider(
                                            downloadId: entry.id!,
                                          ),
                                        )
                                        .when(
                                          data: (progress) {
                                            return t(
                                              context,
                                            )!.downloadingWithProgress(
                                              (progress * 100).toStringAsFixed(
                                                0,
                                              ),
                                            );
                                          },
                                          loading: () => '0%',
                                          error: (error, stack) => 'Error',
                                        )
                                  : t(context)!.totalViews(
                                      NumberFormat.decimalPattern(
                                        ref
                                            .watch(myLocaleProvider)
                                            .languageCode,
                                      ).format(entry.views),
                                    ),
                              style: Theme.of(context).textTheme.displaySmall!
                                  .copyWith(color: colorScheme.onTertiary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
