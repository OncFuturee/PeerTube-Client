import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/download/download.dart';
import 'package:peertube/features/video/playlist/playlist_checkbox.dart';
import 'package:peertube/features/video/playlist/save_to_playlist.dart';
import 'package:peertube/features/video/rating/rating_widget.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:share_plus/share_plus.dart';

class VideoInfo extends ConsumerWidget {
  final ConnectedAccountSQL account;
  final Video? video;
  final VideoDetails? videoDetails;
  final DownloadEntry? downloadEntry;

  const VideoInfo({
    super.key,
    this.video,
    this.videoDetails,
    this.downloadEntry,
    required this.account,
  }) : assert(
         (video != null ? 1 : 0) +
                 (videoDetails != null ? 1 : 0) +
                 (downloadEntry != null ? 1 : 0) ==
             1,
         'Exactly one of video, videoDetails, or downloadEntry must be provided.',
       );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (downloadEntry != null) {
      return _buildVideoContent(context, ref, downloadEntry: downloadEntry);
    }
    final platform = ref.watch(currentPlatformNonNullableProvider);

    if (videoDetails != null) {
      return _buildVideoContent(
        context,
        ref,
        video: videoDetails,
        platform: platform,
      );
    } else if (video != null) {
      return _buildVideoContent(
        context,
        ref,
        video: video!,
        platform: platform,
      );
    }
    return SizedBox.shrink();
  }

  Widget _buildVideoContent(
    BuildContext context,
    WidgetRef ref, {
    VideoAbstract? video,
    DownloadEntry? downloadEntry,
    CurrentPlatformModel? platform,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final dynamic v = video ?? downloadEntry;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Text(v.name, style: textTheme.headlineLarge),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: colorScheme.secondaryContainer,
                          width: 1,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        style: IconButton.styleFrom(
                          shape: const CircleBorder(),
                        ),
                        onPressed: () async => await SharePlus.instance.share(
                          ShareParams(
                            uri: buildUri(
                              v is DownloadEntry ? v.url!.host : platform!.host,
                              '/w/${v.shortUUID}',
                            ),
                          ),
                        ),
                        icon: const Icon(LucideIcons.share2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8.0),
              Text(
                '${timeago(v.publishedAt, context)}  •  ${t(context)!.totalViews(NumberFormat.decimalPattern(ref.watch(myLocaleProvider).languageCode).format(v.views))}',
                style: textTheme.displayMedium!.copyWith(
                  color: colorScheme.onSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              if (v is DownloadEntry) ...[
                Text(v.channelName, style: textTheme.headlineMedium),
                SizedBox(height: 12),
              ],
              if (v.description != null)
                _VideoDescriptionWidget(
                  description: v.description!,
                  videoUuid: v.uuid,
                ),
            ],
          ),
        ),
        if (v is VideoAbstract)
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
            child: _ActionsRow(video: v, account: account),
          ),
      ],
    );
  }
}

class _VideoDescriptionWidget extends ConsumerStatefulWidget {
  final String description;
  final String videoUuid;

  const _VideoDescriptionWidget({
    required this.description,
    required this.videoUuid,
  });

  @override
  _VideoDescriptionWidgetState createState() => _VideoDescriptionWidgetState();
}

class _VideoDescriptionWidgetState
    extends ConsumerState<_VideoDescriptionWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    var processedHtml = md.markdownToHtml(widget.description);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRect(
          child: AnimatedSize(
            duration: const Duration(milliseconds: 75),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: _isExpanded ? double.infinity : 40.0,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: _isExpanded
                        ? null
                        : const NeverScrollableScrollPhysics(),
                    child: CustomHtmlWidget(rawHtml: processedHtml),
                  );
                },
              ),
            ),
          ),
        ),
        if (processedHtml.length > 125) ...{
          const SizedBox(height: 12),
          UnderlinedTextButton(
            onPressed: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            text: _isExpanded ? t(context)!.showLess : t(context)!.showMore,
            textStyle: textTheme.displayMedium!,
            // alignment: Alignment.centerLeft,
          ),
        },
      ],
    );
  }
}

class _ActionsRow extends ConsumerWidget {
  final VideoAbstract video;
  final ConnectedAccountSQL account;

  const _ActionsRow({required this.video, required this.account});

  @override
  Widget build(context, ref) {
    final platform = ref.watch(currentPlatformNonNullableProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          RatingActions(
            videoUuid: video.uuid,
            isUserLoggedIn: !account.isLocal,
          ),
          SizedBox(width: MediaQuery.of(context).size.width * 0.1),
          if (!video.isLive) ...[
            account.isLocal
                ? CustomBottomSheetMenuButton(
                    icon: const Icon(LucideIcons.listPlus),
                    iconSize: 24,
                    listTiles: [
                      WatchLaterCheckboxListTile(
                        host: platform.host,
                        video: video,
                      ),
                    ],
                  )
                : IconButton(
                    onPressed: ref.watch(isOnlineProvider)
                        ? () async => await handleSaveToPlaylist(
                            context,
                            videoUuid: video.uuid,
                          )
                        : null,
                    icon: const Icon(LucideIcons.listPlus),
                  ),
            const SizedBox(width: 8),
            DownloadButton(video: video, account: account),
          ],
          const SizedBox(width: 8),
          IconButton(
            onPressed: ref.watch(isOnlineProvider)
                ? () => GoRouter.of(
                    context,
                  ).push('/report/videos/${video.id}?host=${platform.host}')
                : null,
            icon: const Icon(LucideIcons.flag),
          ),
        ],
      ),
    );
  }
}
