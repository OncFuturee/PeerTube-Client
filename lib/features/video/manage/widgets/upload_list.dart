import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class UploadList extends ConsumerWidget {
  final int accountId;
  const UploadList({required this.accountId, super.key});

  List<Widget> _buildListTilesForStatus(
    BuildContext context,
    WidgetRef ref,
    VideoUpload upload,
  ) {
    final List<Widget> tiles = [];
    tiles.add(
      ListTile(
        leading: const Icon(LucideIcons.pencil),
        title: Text(t(context)!.edit),
        onTap: () => GoRouter.of(
          context,
        ).push('/creator/videos/create/publish/${upload.uploadId}'),
      ),
    );
    switch (upload.status) {
      case UploadStatus.inProgress:
        tiles.add(
          ListTile(
            leading: const Icon(LucideIcons.pause),
            title: Text(t(context)!.pauseUpload),
            onTap: () async {
              Navigator.of(context).pop();
              await ref
                  .read(videoManageServiceProvider)
                  .pauseUpload(uploadId: upload.uploadId, accountId: accountId);
            },
          ),
        );
        tiles.add(
          ListTile(
            leading: Icon(
              LucideIcons.x,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              t(context)!.cancelUpload,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            onTap: () async {
              Navigator.of(context).pop();
              await showDialog<bool>(
                context: context,
                builder: (context) => CustomAlertDialog(
                  title: t(context)!.cancelUpload,
                  textContent: t(context)!.cancelUploadDescription,
                  onConfirm: () async => ref
                      .read(videoManageServiceProvider)
                      .cancelUpload(
                        uploadId: upload.uploadId,
                        accountId: accountId,
                      ),
                ),
              );
            },
          ),
        );
        break;

      case UploadStatus.paused:
        tiles.add(
          ListTile(
            leading: const Icon(LucideIcons.play),
            title: Text(t(context)!.resumeUpload),
            onTap: () async {
              Navigator.of(context).pop();
              ref
                  .read(videoManageServiceProvider)
                  .startUpload(uploadId: upload.uploadId, accountId: accountId);
            },
          ),
        );
        tiles.add(
          ListTile(
            leading: Icon(
              LucideIcons.x,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              t(context)!.cancelUpload,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            onTap: () async {
              Navigator.of(context).pop();
              await showDialog<bool>(
                context: context,
                builder: (context) => CustomAlertDialog(
                  title: t(context)!.cancelUpload,
                  textContent: t(context)!.cancelUploadDescription,
                  onConfirm: () async => ref
                      .read(videoManageServiceProvider)
                      .cancelUpload(
                        uploadId: upload.uploadId,
                        accountId: accountId,
                      ),
                ),
              );
            },
          ),
        );
        break;

      case UploadStatus.failed:
        tiles.add(
          ListTile(
            leading: const Icon(LucideIcons.refreshCw),
            title: Text(t(context)!.retry),
            onTap: () async {
              Navigator.of(context).pop();
              ref
                  .read(videoManageServiceProvider)
                  .startUpload(uploadId: upload.uploadId, accountId: accountId);
            },
          ),
        );
        tiles.add(
          ListTile(
            leading: Icon(
              LucideIcons.x,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              t(context)!.cancelUpload,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            onTap: () async {
              Navigator.of(context).pop();
              await showDialog<bool>(
                context: context,
                builder: (context) => CustomAlertDialog(
                  title: t(context)!.cancelUpload,
                  textContent: t(context)!.cancelUploadDescription,
                  onConfirm: () async => ref
                      .read(videoManageServiceProvider)
                      .cancelUpload(
                        uploadId: upload.uploadId,
                        accountId: accountId,
                      ),
                ),
              );
            },
          ),
        );
        break;

      case UploadStatus.completed:
      case UploadStatus.notStarted:
      case UploadStatus.canceled:
        // No actions
        break;
    }

    return tiles;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uploads = ref.watch(uploadsProvider(accountId: accountId));

    final colorScheme = Theme.of(context).colorScheme;
    return uploads.when(
      data: (uploadsData) {
        if (uploadsData.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }

        return SliverToBoxAdapter(
          child: Column(
            children: uploadsData.map((upload) {
              if (upload.status == UploadStatus.completed) {
                return SizedBox.shrink();
              }
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 68,
                      child: Stack(
                        children: [
                          upload.thumbnailFilePath == null
                              ? Container(
                                  height: 68,
                                  width: 160.0,
                                  color: Theme.of(context).colorScheme.tertiary,
                                  child: Icon(
                                    LucideIcons.imageOff,
                                    size: 48,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    File(upload.thumbnailFilePath!),
                                    width: 160.0,
                                  ),
                                ),
                          if (upload.status == UploadStatus.paused ||
                              upload.status == UploadStatus.failed)
                            Positioned.fill(
                              child: Container(
                                color: beige600.withValues(alpha: 0.8),
                                child: Center(
                                  child: Icon(
                                    upload.status == UploadStatus.paused
                                        ? LucideIcons.pauseCircle
                                        : LucideIcons.alertCircle,
                                    color: colorScheme.onSecondary,
                                    size: 48,
                                  ),
                                ),
                              ),
                            ),

                          if (upload.status == UploadStatus.inProgress)
                            Positioned.fill(
                              child: Container(
                                color: beige600.withValues(alpha: 0.8),
                                child: Center(
                                  child: ref
                                      .watch(
                                        streamUploadProgressProvider(
                                          uploadId: upload.uploadId,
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
                                                        Alignment.bottomCenter,
                                                    end: Alignment.topCenter,
                                                    stops: [progress, progress],
                                                    colors: [
                                                      colorScheme.primary,
                                                      colorScheme
                                                          .secondaryContainer,
                                                    ],
                                                  ).createShader(bounds);
                                                },
                                                child: Icon(
                                                  LucideIcons.uploadCloud,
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
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            upload.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(switch (upload.status) {
                            UploadStatus.inProgress =>
                              ref
                                  .watch(
                                    streamUploadProgressProvider(
                                      uploadId: upload.uploadId,
                                    ),
                                  )
                                  .when(
                                    data: (progress) {
                                      return t(context)!.uploadInProgress(
                                        (progress * 100).toStringAsFixed(0),
                                      );
                                    },
                                    loading: () => '0%',
                                    error: (error, stack) =>
                                        t(context)!.error(error.toString()),
                                  ),
                            UploadStatus.paused => t(context)!.uploadPaused,
                            UploadStatus.canceled => t(context)!.uploadCanceled,
                            UploadStatus.failed => t(context)!.uploadFailed,
                            _ => '',
                          }, style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 2),
                          // Text(
                          //   ,
                          //   style: Theme.of(context)
                          //       .textTheme
                          //       .bodySmall
                          //       ?.copyWith(
                          //         color: Theme.of(context)
                          //             .colorScheme
                          //             .onSecondaryContainer,
                          //       ),
                          // ),
                        ],
                      ),
                    ),
                    CustomBottomSheetMenuButton(
                      listTiles: _buildListTilesForStatus(context, ref, upload),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        );
      },

      loading: () => const SliverToBoxAdapter(
        child: Padding(padding: EdgeInsets.all(24.0), child: SizedBox.shrink()),
      ),

      error: (error, stack) => SliverToBoxAdapter(
        child: Padding(padding: EdgeInsets.all(24.0), child: SizedBox.shrink()),
      ),
    );
  }
}
