import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/download/video_download_providers.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/features/video/video_resolution_enum.dart';
import 'package:peertube/routes/routes.dart';
import 'package:peertube/shared/shared.dart';

class VideoDownloadModal extends ConsumerStatefulWidget {
  final VideoDetails videoDetails;
  final ConnectedAccountSQL account;
  final Function onDownloadStarted;
  final bool useVideoHost;

  const VideoDownloadModal({
    super.key,
    required this.account,
    required this.videoDetails,
    required this.onDownloadStarted,
    this.useVideoHost = false,
  });

  @override
  ConsumerState<VideoDownloadModal> createState() => _VideoDownloadModalState();
}

class _VideoDownloadModalState extends ConsumerState<VideoDownloadModal> {
  int? selectedIndex;

  List<VideoFile> getVideoFiles() {
    final hls = widget.videoDetails.getHlsPlaylist();
    if (hls != null) return hls.files;
    return widget.videoDetails.files;
  }

  @override
  Widget build(BuildContext context) {
    final videoFiles = getVideoFiles();
    VideoFile? findAudioFileOnly() {
      try {
        return videoFiles.firstWhere(
          (f) => f.resolution.id == VideoResolution.noVideo.value,
        );
      } catch (e) {
        return null;
      }
    }

    int getFileSize(VideoFile file) {
      final hasAudio = file.hasAudio ?? true;
      final hasVideo =
          file.hasVideo ??
          (file.resolution.id ?? 0) == VideoResolution.noVideo.value;

      if (hasAudio && hasVideo) return file.size;
      if (hasAudio) return file.size;

      final audio = findAudioFileOnly();

      return file.size + (audio?.size ?? 0);
    }

    if (videoFiles.isEmpty) {
      return CustomDialog(content: Text(t(context)!.noFileFound));
    }

    return CustomAlertDialog(
      title: t(context)!.downloadTheVideo,
      textContent:
          'You are about to download a video. Once downloaded, it will be available offline in the Downloads section of your Library.',
      secondContent: 'Please select a resolution to download:',
      content: RadioGroup<int>(
        groupValue: selectedIndex,
        onChanged: (val) {
          setState(() {
            selectedIndex = val;
          });
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(videoFiles.length, (i) {
              final opt = videoFiles[i];
              return RadioListTile<int>(
                value: i,
                title: Text(opt.resolution.label),
                secondary: Text(
                  humanFileSize(getFileSize(opt)),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              );
            }),
          ],
        ),
      ),
      onConfirm: selectedIndex != null
          ? () async {
              final downloadEndedMessage = t(
                context,
              )!.downloadHasCompletedSuccessfully(widget.videoDetails.name);
              String? path = ref.read(downloadPathProvider);
              final appDir = await getApplicationDocumentsDirectory();
              final downloadPath = path ?? appDir.path;
              final accountFolder =
                  '$downloadPath/${widget.account.username}@${widget.account.host}';
              final dir = Directory(accountFolder);
              if (path == null || await requestStoragePermission()) {
                if (!await dir.exists()) {
                  await dir.create(recursive: true);
                }

                final router = ref.read(goRouterProvider);
                if (!context.mounted) return;
                final underlinedTextButton = UnderlinedTextButton(
                  onPressed: () => router.go('/library/downloads'),
                  text: t(context)!.show,
                  textStyle: Theme.of(context).textTheme.bodyMedium!,
                  alignment: Alignment.center,
                );
                ref
                    .read(downloadEntriesProvider.notifier)
                    .downloadAndTrack(
                      accountId: widget.account.id!,
                      video: widget.videoDetails,
                      videoFile: videoFiles[selectedIndex!],
                      videoFileSize: getFileSize(videoFiles[selectedIndex!]),
                      savePath: accountFolder,
                      useVideoHost: widget.useVideoHost,
                      onDownloadEnded: () {
                        return CustomSnackbar.showWithoutContext(
                          isSuccess: true,
                          message: downloadEndedMessage,
                          trailing: underlinedTextButton,
                        );
                      },
                    );
                if (context.mounted) {
                  widget.onDownloadStarted();
                }
              }
            }
          : null,
      confirmText: t(context)!.startDownload,
    );
  }
}

class DeleteVideoDownloadModal extends ConsumerWidget {
  final int downloadId;

  const DeleteVideoDownloadModal({super.key, required this.downloadId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomAlertDialog(
      title: t(context)!.deleteFromDownloads,
      textContent: t(context)!.youWillNoLongerBeAbleToWatchThisVideoOffline,
      confirmText: t(context)!.delete,
      onConfirm: () async {
        try {
          await ref
              .read(downloadEntriesProvider.notifier)
              .deleteDownload(downloadId);
          if (context.mounted) {
            CustomSnackbar.show(
              context,
              isSuccess: true,
              message: t(context)!.videoDeletedFromDownloads,
            );
          }
        } catch (e) {
          if (context.mounted) {
            CustomSnackbar.show(
              context,
              isSuccess: false,
              message: t(context)!.error(e.toString()),
            );
          }
        }
      },
    );
  }
}
