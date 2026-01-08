import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/video/player/video_progress_indicator.dart';
import 'package:peertube/features/video/playlist/playlist_element_list_view.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/routes/video/adaptive_video_screen.dart';
import 'package:peertube/shared/shared.dart';

class PlaylistModal extends ConsumerWidget {
  final double? sheetSize;
  final DraggableScrollableController controller;

  const PlaylistModal({
    super.key,
    required this.sheetSize,
    required this.controller,
  });

  @override
  Widget build(context, ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final playlistState = ref.watch(myPlaylistStateProvider);
    if (playlistState.playlist == null) return const SizedBox();
    final clampedSheetSize = (sheetSize ?? 0.6).clamp(0.3, 1.0);
    return DraggableScrollableSheet(
      controller: controller,
      snap: true,
      initialChildSize: clampedSheetSize,
      maxChildSize: 0.95,
      minChildSize: 0.0,
      snapSizes: [0.0, clampedSheetSize, 0.95],
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          color: colorScheme.secondary,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: CustomFutureBuilder(
            future: ref.read(networkServiceProvider).getHost(),
            onData: (host) {
              return CustomScrollView(
                controller: scrollController,
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            margin: const EdgeInsets.only(top: 12),
                            height: 4.0,
                            width: 32.0,
                            decoration: BoxDecoration(
                              color: colorScheme.onSecondary,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              playlistState.playlist!.displayName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '• ${playlistState.currentIndex + 1} / ${playlistState.playlist!.videosLength}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => controller.animateTo(
                                0.0,
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.bounceIn,
                              ),
                            ),
                          ],
                        ),
                        if (playlistState.playlist!.videoChannel != null)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '${playlistState.playlist!.videoChannel!.name}@${playlistState.playlist!.videoChannel!.host}',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  PlaylistElementsSliverList(
                    host: host,
                    playlist: playlistState.playlist!,
                    pageSize: 20,
                    fetchMethod: PlaylistElementsFetchMethod.notifier,
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class PlaylistBottomSheet extends ConsumerWidget {
  const PlaylistBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerPosition = ref.watch(playerPositionProvider);
    final playlistState = ref.watch(myPlaylistStateProvider);
    final controller = DraggableScrollableController();

    final sheetSize = playerPosition != null
        ? (MediaQuery.of(context).size.height -
                  playerPosition.dy -
                  videoProgressIndicatorHeight / 2) /
              MediaQuery.of(context).size.height
        : null;

    return Stack(
      children: [
        Positioned(
          right: 16,
          bottom: 16,
          child: SizedBox(
            width: MediaQuery.of(context).size.width - 32,
            child: Material(
              color:
                  Theme.of(context).listTileTheme.tileColor ??
                  Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8.0),
              child: ListTile(
                onTap: () => controller.animateTo(
                  sheetSize ?? 0.4,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.bounceIn,
                ),
                leading: const Icon(LucideIcons.listVideo),
                title: Text(
                  playlistState.hasNext
                      ? t(context)!.nextInPlaylist(
                          playlistState
                              .queue[playlistState.currentIndex + 1]
                              .video
                              .name,
                        )
                      : t(context)!.endOfPlaylist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  '${playlistState.playlist!.displayName} • ${playlistState.currentIndex + 1} / ${playlistState.playlist?.videosLength}',
                ),
                trailing: const Icon(LucideIcons.chevronUp),
                tileColor:
                    Theme.of(context).listTileTheme.tileColor ??
                    Theme.of(context).cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  side: const BorderSide(color: Colors.grey, width: 1.0),
                ),
              ),
            ),
          ),
        ),
        PlaylistModal(sheetSize: sheetSize, controller: controller),
      ],
    );
  }
}
