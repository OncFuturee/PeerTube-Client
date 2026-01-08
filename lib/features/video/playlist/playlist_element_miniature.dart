import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/shared/shared.dart';

class PlaylistElementMiniature extends ConsumerWidget {
  final VideoPlaylistElement videoPlaylistElement;
  final String host;
  final VoidCallback? onTap;
  final bool active;

  const PlaylistElementMiniature({
    super.key,
    required this.videoPlaylistElement,
    required this.host,
    this.onTap,
    this.active = false,
  });

  @override
  Widget build(context, ref) {
    final video = videoPlaylistElement.video;
    final thumbnailUrl = video.previewPath != null
        ? buildUri(host, video.previewPath!).toString()
        : null;
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      selected: active,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: thumbnailUrl != null
          ? Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomCachedNetworkImage(
                    imageUrl: thumbnailUrl,
                    width: 100,
                  ),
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
                      color: colorScheme.surface.withValues(alpha: 0.8),
                    ),
                    child: active
                        ? PlayingIndicator()
                        : Text(
                            formatDuration(Duration(seconds: video.duration)),
                            semanticsLabel: Duration(
                              seconds: video.duration,
                            ).toString(),
                            style: Theme.of(context).textTheme.labelMedium!
                                .copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                  ),
                ),
              ],
            )
          : const Icon(Icons.image_not_supported, size: 56),
      title: Text(video.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${video.channel.name}@${video.channel.host}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
          Text(
            '${timeago(video.publishedAt, context)} • ${t(context)!.totalViews(NumberFormat.decimalPattern(ref.watch(myLocaleProvider).languageCode).format(video.views))}',
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
          if (videoPlaylistElement.startTimestamp != null ||
              videoPlaylistElement.stopTimestamp != null)
            Text(
              videoPlaylistElement.startTimestamp != null &&
                      videoPlaylistElement.stopTimestamp != null
                  ? t(context)!.startsAtAndStopsAt(
                      formatDuration(
                        Duration(seconds: videoPlaylistElement.startTimestamp!),
                      ),
                      formatDuration(
                        Duration(seconds: videoPlaylistElement.stopTimestamp!),
                      ),
                    )
                  : videoPlaylistElement.startTimestamp != null
                  ? t(context)!.startsAt(
                      formatDuration(
                        Duration(seconds: videoPlaylistElement.startTimestamp!),
                      ),
                    )
                  : t(context)!.stopsAt(
                      formatDuration(
                        Duration(seconds: videoPlaylistElement.stopTimestamp!),
                      ),
                    ),
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
        ],
      ),
      onTap: onTap,
    );
  }
}
