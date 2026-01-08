import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/subscription/subscription_button.dart';
import 'package:peertube/shared/shared.dart';
import 'package:shimmer/shimmer.dart';

class VideoChannelMiniature extends ConsumerWidget {
  final VideoChannelDetails videoChannel;
  final String host;
  final BasePlatform? platform;
  final bool showStatsAndDescription;
  final bool? isSubscribed;
  final bool showManageButton;
  final VoidCallback? onDelete;
  final File? avatar;
  final File? banner;

  const VideoChannelMiniature({
    super.key,
    required this.videoChannel,
    required this.host,
    this.platform,
    this.showStatsAndDescription = true,
    this.isSubscribed,
    this.showManageButton = false,
    this.onDelete,
    this.banner,
    this.avatar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (platform == null) {
      final asyncPlatform = ref.watch(platformProvider(videoChannel.host));
      return asyncPlatform.when(
        data: (platformData) => _buildContent(context, ref, platformData),
        loading: () => VideoChannelMiniatureLoading(
          showStatsAndDescription: showStatsAndDescription,
          isSubscribed: isSubscribed,
        ),
        error: (_, _) => VideoChannelMiniatureLoading(
          showStatsAndDescription: showStatsAndDescription,
          isSubscribed: isSubscribed,
        ),
      );
    }
    return _buildContent(context, ref, platform!);
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    BasePlatform platformData,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          GoRouter.of(
            context,
          ).push('/video-channel/${videoChannel.name}@${videoChannel.host}');
        },
        child: Column(
          children: [
            if (banner != null)
              Container(
                margin: const EdgeInsets.only(left: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2.0),
                  child: Image.file(
                    banner!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.0),
                    color: colorScheme.surfaceContainerHighest,
                  ),
                  margin: const EdgeInsets.only(left: 16),
                  padding: const EdgeInsets.only(
                    left: 56,
                    top: 16,
                    right: 16,
                    bottom: 16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              videoChannel.displayName,
                              style: textTheme.displayLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            if (showStatsAndDescription)
                              Row(
                                children: [
                                  Icon(
                                    LucideIcons.youtube,
                                    size: 12,
                                    color: colorScheme.onTertiary,
                                  ),
                                  const SizedBox(width: 4),
                                  videoChannel.videosCount != null
                                      ? Text(
                                          t(context)!.totalVideos(
                                            NumberFormat.decimalPattern(
                                              ref
                                                  .watch(myLocaleProvider)
                                                  .languageCode,
                                            ).format(videoChannel.videosCount),
                                          ),
                                        )
                                      : AsyncValueWidget(
                                          value: ref.watch(
                                            totalDataProvider(
                                              '/video-channels/${videoChannel.name}${videoChannel.isLocal ? '' : '@${videoChannel.host}'}/videos',
                                            ),
                                          ),
                                          dataBuilder: (total) => Text(
                                            t(context)!.totalVideos(
                                              NumberFormat.decimalPattern(
                                                ref
                                                    .watch(myLocaleProvider)
                                                    .languageCode,
                                              ).format(total),
                                            ),
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                                  color: colorScheme.onTertiary,
                                                ),
                                          ),
                                        ),
                                  const SizedBox(width: 12),
                                  Icon(
                                    LucideIcons.users,
                                    size: 12,
                                    color: colorScheme.onTertiary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    t(context)!.videochannelFollowersCount(
                                      NumberFormat.decimalPattern(
                                        ref
                                            .watch(myLocaleProvider)
                                            .languageCode,
                                      ).format(videoChannel.followersCount),
                                    ),
                                    style: textTheme.displayMedium!.copyWith(
                                      color: colorScheme.onTertiary,
                                    ),
                                  ),
                                ],
                              ),
                            if (!showStatsAndDescription)
                              Text(
                                t(context)!.onThePlatform(platformData.name),
                                style: textTheme.displayMedium!.copyWith(
                                  color: colorScheme.onSecondary,
                                ),
                              ),
                            SizedBox(height: showStatsAndDescription ? 6 : 14),
                            if (videoChannel.description != null &&
                                showStatsAndDescription)
                              Text(
                                videoChannel.description!,
                                style: textTheme.displayMedium!.copyWith(
                                  color: colorScheme.onSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if (!showStatsAndDescription ||
                                isSubscribed != null) ...[
                              SizedBox(
                                height: showStatsAndDescription ? 18 : 0,
                              ),
                              Row(
                                children: [
                                  if (isSubscribed != null)
                                    Expanded(
                                      child: SubscribeButton(
                                        subscriptionId:
                                            '${videoChannel.name}@${videoChannel.host}',
                                        initialSubscribed: isSubscribed!,
                                      ),
                                    ),
                                  if (videoChannel.support != null) ...[
                                    if (isSubscribed != null)
                                      const SizedBox(width: 12),
                                    Expanded(
                                      child: UnderlinedTextButton(
                                        onPressed: () => showDialog(
                                          context: context,
                                          builder: (context) => CustomDialog(
                                            content: Padding(
                                              padding: const EdgeInsets.only(
                                                top: 4.0,
                                              ),
                                              child: CustomHtmlWidget(
                                                rawHtml: md.markdownToHtml(
                                                  videoChannel.support!,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        text: t(context)!.support,
                                        textStyle: textTheme.displayLarge!,
                                        alignment: Alignment.centerLeft,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (showManageButton) ...[
                        const SizedBox(width: 8),
                        CustomBottomSheetMenuButton(
                          listTiles: [
                            ListTile(
                              title: Text(t(context)!.manageTheChannel),
                              leading: Icon(LucideIcons.pencil),
                              onTap: () {
                                Navigator.of(context).pop();
                                GoRouter.of(context).push(
                                  '/creator/video-channels/manage/${videoChannel.name}',
                                );
                              },
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                                showUnavailableFeatureDialog(context);
                              },
                              child: ListTile(
                                enabled: false,
                                title: Text(t(context)!.viewChannelActivity),
                                leading: Icon(LucideIcons.activity),
                              ),
                            ),
                            ListTile(
                              title: Text(t(context)!.deleteTheChannel),
                              leading: Icon(LucideIcons.trash),
                              onTap: () async {
                                final name = videoChannel.name;
                                await showDialog(
                                  context: context,
                                  builder: (BuildContext dialogContext) {
                                    return StatefulBuilder(
                                      builder: (context, setDialogState) {
                                        final formKey = GlobalKey<FormState>();
                                        return CustomAlertDialog(
                                          title: t(context)!.delete,
                                          textContent: t(context)!
                                              .channelDeletionDescription(
                                                videoChannel.name,
                                              ),
                                          content: SizedBox(
                                            width: double.maxFinite,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  t(
                                                    context,
                                                  )!.channelDeletionHint(
                                                    videoChannel.name,
                                                  ),
                                                  style:
                                                      textTheme.headlineLarge,
                                                ),
                                                SizedBox(height: 12),
                                                Form(
                                                  key: formKey,
                                                  child: CustomTextFormField(
                                                    validator: (value) {
                                                      if (value == null ||
                                                          value.trim() !=
                                                              name) {
                                                        return t(
                                                          context,
                                                        )!.nameDoesNotMatch;
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          onConfirm: () async {
                                            if (formKey.currentState!
                                                .validate()) {
                                              if (onDelete != null) {
                                                onDelete!();
                                              }
                                              Navigator.of(dialogContext).pop();
                                            }
                                          },
                                          shouldPopOnConfirm: false,
                                        );
                                      },
                                    );
                                  },
                                );
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: avatar == null
                      ? AvatarBuilder(
                          host: host,
                          name: videoChannel.displayName,
                          size: 55,
                          borderRadius: 2,
                          actorImageList: videoChannel.avatars,
                        )
                      : Image.file(
                          avatar!,
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 32.0, top: 48.0),
                  child: AvatarBuilder(
                    host: videoChannel.host,
                    name: platformData.name,
                    size: 28,
                    borderRadius: 6,
                    actorImageList: platformData.avatars,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VideoChannelMiniatureLoading extends ConsumerWidget {
  final bool showStatsAndDescription;
  final bool? isSubscribed;

  const VideoChannelMiniatureLoading({
    super.key,
    this.showStatsAndDescription = true,
    this.isSubscribed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Shimmer.fromColors(
        baseColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        highlightColor: colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.3,
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2.0),
            color: colorScheme.surfaceContainerHighest,
          ),
          margin: const EdgeInsets.only(left: 16),
          padding: const EdgeInsets.only(
            left: 56,
            top: 16,
            right: 16,
            bottom: 16,
          ),
        ),
      ),
    );
  }
}
