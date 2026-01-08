import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/download/video_download_modal.dart';
import 'package:peertube/features/video/download/video_download_model.dart';
import 'package:peertube/features/video/download/video_download_providers.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';

class DownloadButton extends ConsumerWidget {
  const DownloadButton({super.key, required this.video, required this.account});

  final VideoAbstract video;
  final ConnectedAccountSQL account;

  Widget _buildDownloadIconButton({VoidCallback? onPressed, Widget? icon}) {
    return IconButton(
      onPressed: onPressed,
      icon: icon ?? const Icon(LucideIcons.download),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    void onDownloadStarted() {
      final router = ref.read(goRouterProvider);
      CustomSnackbar.show(
        context,
        isSuccess: true,
        message: t(context)!.downloading,
        trailing: UnderlinedTextButton(
          onPressed: () => router.push('/library/downloads'),
          text: t(context)!.show,
          textStyle: Theme.of(context).textTheme.bodyMedium!,
          alignment: Alignment.center,
        ),
      );
    }

    if (ref.watch(isOnlineProvider) == false ||
        !(video is VideoDetails && (video as VideoDetails).downloadEnabled)) {
      return _buildDownloadIconButton(onPressed: null);
    }
    final downloadEntry = ref.watch(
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
    final download = downloadEntry;
    if (download == null) {
      // Not downloaded
      return _buildDownloadIconButton(
        onPressed: () {
          final details = video as VideoDetails;
          showDialog(
            context: context,
            builder: (context) => VideoDownloadModal(
              videoDetails: details,
              account: account,
              onDownloadStarted: onDownloadStarted,
            ),
          );
        },
      );
    } else {
      switch (download.status) {
        case DownloadStatus.notStarted:
          return _buildDownloadIconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => VideoDownloadModal(
                  videoDetails: video as VideoDetails,
                  account: account,
                  onDownloadStarted: onDownloadStarted,
                ),
              );
            },
          );
        case DownloadStatus.inProgress:
          final progressStream = ref.watch(
            streamDownloadProgressProvider(downloadId: download.id!),
          );
          return progressStream.when(
            data: (progress) {
              return _buildDownloadIconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (context) => CustomAlertDialog(
                    title: 'Download in progress...',
                    textContent: 'The download is currently in progress.',
                    secondContent: 'Do you want to cancel this download?',
                    confirmText: 'Cancel download',
                    onConfirm: () => ref
                        .read(downloadEntriesProvider.notifier)
                        .cancelDownload(id: download.id!),
                  ),
                ),
                icon: Stack(
                  alignment: Alignment.center,
                  children: [
                    ShaderMask(
                      shaderCallback: (Rect bounds) {
                        return LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [progress, progress],
                          colors: [
                            colorScheme.primary,
                            colorScheme.secondaryContainer,
                          ],
                        ).createShader(bounds);
                      },
                      child: Icon(LucideIcons.download, color: Colors.white),
                    ),
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 3.0,
                      strokeCap: StrokeCap.round,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        colorScheme.primary,
                      ),
                      backgroundColor: colorScheme.secondaryContainer,
                    ),
                  ],
                ),
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (error, stack) => _buildDownloadIconButton(onPressed: null),
          );
        case DownloadStatus.completed:
          return IconButton(
            onPressed: () => showDialog(
              context: context,
              builder: (context) =>
                  DeleteVideoDownloadModal(downloadId: download.id!),
            ),
            icon: const Icon(LucideIcons.checkCircle),
          );
        case DownloadStatus.failed:
          return IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => VideoDownloadModal(
                  videoDetails: video as VideoDetails,
                  account: account,
                  onDownloadStarted: onDownloadStarted,
                ),
              );
            },
            icon: const Icon(LucideIcons.refreshCcw),
          );
        default:
          return _buildDownloadIconButton(onPressed: null);
      }
    }
  }
}
