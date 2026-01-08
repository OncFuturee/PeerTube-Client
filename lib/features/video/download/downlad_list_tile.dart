import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/download/video_download_modal.dart';
import 'package:peertube/features/video/download/video_download_model.dart';
import 'package:peertube/features/video/download/video_download_providers.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';

class DownloadListTile extends ConsumerWidget {
  const DownloadListTile({
    super.key,
    required this.video,
    required this.account,
    required this.isOnSepiaSearch,
  });

  final Video video;
  final ConnectedAccountSQL account;
  final bool isOnSepiaSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void handleDownload() async {
      if (isOnSepiaSearch) {
        try {
          final config = await ref.watch(
            configServerProvider(host: video.channel.host).future,
          );

          if (compareVersions(config.serverVersion, '6.3.0') < 0) {
            if (context.mounted) {
              CustomSnackbar.show(
                context,
                isSuccess: false,
                message: t(context)!.unsupportedVersion,
              );
            }
            return;
          }
        } on PlatformUnreachableException {
          if (context.mounted) {
            await showPlatformNotRespondingDialog(context, video.channel.host);
          }
          return;
        }
      }

      final videoDetails = isOnSepiaSearch
          ? await ref
                .read(videoDatasourceProvider)
                .fetchVideoFromHost(
                  videoUuid: video.uuid,
                  host: video.account.host,
                )
          : await ref.read(videoDatasourceProvider).fetchVideo(video.uuid);
      if (videoDetails.downloadEnabled) {
        if (context.mounted) {
          final router = ref.read(goRouterProvider);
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
                  onPressed: () => router.push('/library/downloads'),
                  text: t(context)!.show,
                  textStyle: Theme.of(context).textTheme.bodyMedium!,
                  alignment: Alignment.center,
                ),
              ),
              useVideoHost: isOnSepiaSearch,
            ),
          );
        }
      } else {
        if (context.mounted) {
          CustomSnackbar.show(
            context,
            isSuccess: false,
            message: t(context)!.downloadIsNotEnabledForThisVideo,
          );
        }
      }
    }

    final download = ref.watch(
      downloadEntriesProvider.select((entries) {
        return entries.values
            .where(
              (entry) =>
                  entry.videoDownloadedUuid == video.uuid &&
                  entry.accountId == account.id,
            )
            .cast<DownloadEntry?>()
            .firstOrNull;
      }),
    );
    if (download == null) {
      return ListTile(
        leading: const Icon(LucideIcons.download),
        title: Text(t(context)!.downloadTheVideo),
        onTap: handleDownload,
      );
    } else {
      switch (download.status) {
        case DownloadStatus.notStarted:
          return ListTile(onTap: handleDownload);
        case DownloadStatus.inProgress:
          final progressStream = ref.watch(
            streamDownloadProgressProvider(downloadId: download.id!),
          );
          return progressStream.when(
            data: (progress) {
              return ListTile(
                onTap: null,
                leading: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(LucideIcons.download),
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 2.0,
                    ),
                  ],
                ),
                title: Text(
                  t(context)!.downloadingWithProgress(
                    (progress * 100).toStringAsFixed(0),
                  ),
                ),
              );
            },
            loading: () => ListTile(leading: const CircularProgressIndicator()),
            error: (error, stack) => ListTile(
              leading: const Icon(LucideIcons.alertTriangle),
              title: Text(t(context)!.error('')),
              subtitle: Text(
                error.toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        case DownloadStatus.completed:
          return ListTile(
            leading: const Icon(LucideIcons.trash),
            title: Text(t(context)!.deleteFromDownloads),
            onTap: () {
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (context) =>
                    DeleteVideoDownloadModal(downloadId: download.id!),
              );
            },
          );
        case DownloadStatus.failed:
          return ListTile(
            leading: const Icon(LucideIcons.refreshCcw),
            title: Text(t(context)!.downloadFailed),
            subtitle: Text(
              download.errorMessage ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: handleDownload,
          );
        default:
          return ListTile(
            leading: const Icon(LucideIcons.alertTriangle),
            title: Text('Unknown download status'),
            subtitle: Text('Status: ${download.status.toString()}'),
          );
      }
    }
  }
}
