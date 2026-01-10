import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:shimmer/shimmer.dart';

// ============================================================================
// PROVIDERS
// ============================================================================

final creatorScreenKeyProvider = StateProvider.autoDispose<Key>(
  (ref) => UniqueKey(),
);

// ============================================================================
// MAIN SCREEN
// ============================================================================

class CreatorScreen extends ConsumerWidget {
  const CreatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      key: ref.watch(creatorScreenKeyProvider),
      appBar: AppBar(
        title: Text(t(context)!.myVideos),
        actions: const [AccountAction()],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(creatorScreenKeyProvider.notifier).state = UniqueKey();
        },
        child: AsyncValueWidget(
          value: ref.read(currentConnectedAccountProvider),
          dataBuilder: (account) => Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle(title: t(context)!.myChannels),
                        _ChannelsList(account: account),
                        const SizedBox(height: 6),
                        _SectionTitle(title: t(context)!.myVideos),
                        const SizedBox(height: 6),
                      ],
                    ),
                  ),
                  UploadList(accountId: account.id!),
                  MyVideoList(
                    key: ValueKey(
                      ref
                          .watch(uploadsProvider(accountId: account.id!))
                          .hashCode,
                    ),
                    params: VideoParams(isLive: false),
                    account: account,
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 120)),
                ],
              ),
              _BottomPublishSection(account: account),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION TITLE
// ============================================================================

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ============================================================================
// CHANNELS LIST
// ============================================================================

class _ChannelsList extends ConsumerWidget {
  const _ChannelsList({required this.account});

  final ConnectedAccountSQL account;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomFutureBuilder(
      future: ref
          .read(accountDatasourceProvider)
          .fetchVideoChannels(
            account.username,
            commonParams: ChannelParams(count: 4),
          ),
      onLoading: const _ChannelsListShimmer(),
      onData: (channels) => _ChannelsListLoaded(channels: channels),
    );
  }
}

class _ChannelsListShimmer extends StatelessWidget {
  const _ChannelsListShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        separatorBuilder: (_, _) => const SizedBox(width: 0),
        itemBuilder: (_, _) => const Padding(
          padding: EdgeInsets.only(right: 12.0),
          child: _ChannelItemShimmer(),
        ),
      ),
    );
  }
}

class _ChannelsListLoaded extends StatelessWidget {
  const _ChannelsListLoaded({required this.channels});

  final List<VideoChannelDetails> channels;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: channels.length + 1,
        itemBuilder: (ctx, index) {
          if (index == channels.length) {
            return const _ViewAllChannelsButton();
          }
          return _ChannelItem(channel: channels[index]);
        },
      ),
    );
  }
}

// ============================================================================
// CHANNEL ITEM
// ============================================================================

class _ChannelItem extends ConsumerWidget {
  const _ChannelItem({required this.channel});

  final VideoChannelDetails channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () =>
          context.push('/video-channel/${channel.name}@${channel.host}'),
      child: Padding(
        padding: const EdgeInsets.only(right: 24.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AvatarBuilder(size: 58, host: channel.host, name: channel.name, actorImageList: channel.avatars,),
            const SizedBox(width: 8),
            _ChannelInfo(channel: channel),
          ],
        ),
      ),
    );
  }
}

class _ChannelInfo extends ConsumerWidget {
  const _ChannelInfo({required this.channel});

  final VideoChannelDetails channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(myLocaleProvider).countryCode;
    final followersText = t(context)!.totalFollowers(
      NumberFormat.decimalPattern(locale).format(channel.followersCount),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 110),
          child: Text(
            channel.displayName,
            style: Theme.of(
              context,
            ).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          followersText,
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
        if (channel.videosCount != null)
          Text(
            channel.videosCount.toString(),
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
      ],
    );
  }
}

class _ChannelItemShimmer extends StatelessWidget {
  const _ChannelItemShimmer();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final baseColor = colorScheme.surfaceContainerHighest;
    final highlightColor = colorScheme.secondaryContainer;
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: baseColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              _ShimmerBox(width: 120, height: 14),
              const SizedBox(height: 6),
              _ShimmerBox(width: 80, height: 12),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  const _ShimmerBox({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _ViewAllChannelsButton extends StatelessWidget {
  const _ViewAllChannelsButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 150),
          child: TextButton(
            onPressed: () => context.push('/creator/video-channels'),
            child: Text(
              t(context)!.viewAllMyChannels,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// BOTTOM PUBLISH SECTION
// ============================================================================

class _BottomPublishSection extends StatelessWidget {
  const _BottomPublishSection({required this.account});

  final ConnectedAccountSQL account;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _GradientOverlay(),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _PublishButton(accountId: account.id!),
              const SizedBox(height: 12),
              const _QuotaInfo(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }
}

class _GradientOverlay extends StatelessWidget {
  const _GradientOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 100,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Theme.of(context).colorScheme.surfaceContainerLowest,
            ],
            stops: const [0.0, 0.7],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// QUOTA INFO
// ============================================================================

class _QuotaInfo extends ConsumerWidget {
  const _QuotaInfo();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomFutureBuilder(
      future: _QuotaChecker.computeQuota(ref),
      onLoading: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Shimmer.fromColors(
          baseColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          highlightColor: Theme.of(context).colorScheme.secondaryContainer,
          child: Container(
            height: 18,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
      onData: (data) {
        return Text(data.getMessage(context), textAlign: TextAlign.center);
      },
    );
  }
}

class _QuotaInfoModel {
  final int remainingTotal;
  final int remainingDaily;
  final bool isUnlimitedTotal;
  final bool isUnlimitedDaily;

  const _QuotaInfoModel({
    required this.remainingTotal,
    required this.remainingDaily,
    required this.isUnlimitedTotal,
    required this.isUnlimitedDaily,
  });

  bool get hasAnyQuota =>
      isUnlimitedTotal ||
      isUnlimitedDaily ||
      remainingTotal > 0 ||
      remainingDaily > 0;

  bool canUpload(int fileSize) {
    if (!isUnlimitedDaily && remainingDaily < fileSize) return false;
    if (!isUnlimitedTotal && remainingTotal < fileSize) return false;
    return true;
  }

  String getMessage(BuildContext context) {
    if (isUnlimitedDaily && isUnlimitedTotal) {
      return t(context)!.noUploadLimits;
    }

    final daily = isUnlimitedDaily ? null : humanFileSize(remainingDaily);
    final total = isUnlimitedTotal ? null : humanFileSize(remainingTotal);

    if (isUnlimitedTotal) {
      return t(context)!.youHaveRemainingToday(daily ?? '');
    }
    if (isUnlimitedDaily) {
      return t(context)!.youHaveStorageRemaining(total ?? '');
    }

    return t(
      context,
    )!.youHaveTotalRemainingIncludingDailyToday(total ?? '', daily ?? '');
  }
}

// ============================================================================
// PUBLISH BUTTON
// ============================================================================

class _PublishButton extends ConsumerStatefulWidget {
  const _PublishButton({required this.accountId});

  final int accountId;

  @override
  ConsumerState<_PublishButton> createState() => _PublishButtonState();
}

class _PublishButtonState extends ConsumerState<_PublishButton> {
  static final ImagePicker _imagePicker = ImagePicker();
  bool _isLoading = false;

  Future<void> _handleVideoSelection(ImageSource source) async {
    setState(() => _isLoading = true);

    try {
      final video = await _imagePicker.pickVideo(source: source);

      if (!mounted || video == null) return;

      final file = File(video.path);
      final fileSize = await file.length();

      if (!mounted) return;

      final hasQuota = await _QuotaChecker.checkQuota(
        context: context,
        ref: ref,
        fileSize: fileSize,
      );

      if (!hasQuota || !mounted) return;

      ref.read(currentVideoFileToUploadProvider.notifier).update((_) => file);
      context.push('/creator/videos/create/preview');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _showPublishModal(ConfigServer config) async {
    final quotaStatus = await _QuotaChecker.getQuotaStatus(ref, context);

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (ctx) => _PublishModal(
        config: config,
        quotaStatus: quotaStatus,
        onVideoSelection: _handleVideoSelection,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AsyncValueWidget(
      value: ref.watch(currentConfigServerProvider),
      loadingWidget: const CustomElevatedButton(
        child: CircularProgressIndicator(),
      ),
      dataBuilder: (config) {
        if (config == null) return const SizedBox.shrink();

        return CustomElevatedButton(
          onPressed: _isLoading ? null : () => _showPublishModal(config),
          child: _isLoading
              ? const CircularProgressIndicator()
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(LucideIcons.plus, size: 48),
                    ),
                    Text(t(context)!.publish),
                  ],
                ),
        );
      },
    );
  }
}

// ============================================================================
// QUOTA STATUS
// ============================================================================

class _QuotaStatus {
  final bool hasQuota;
  final String? errorMessage;

  const _QuotaStatus({required this.hasQuota, this.errorMessage});
}

// ============================================================================
// PUBLISH MODAL
// ============================================================================

class _PublishModal extends StatelessWidget {
  const _PublishModal({
    required this.config,
    required this.quotaStatus,
    required this.onVideoSelection,
  });

  final ConfigServer config;
  final _QuotaStatus quotaStatus;
  final void Function(ImageSource) onVideoSelection;

  void _handleDisabledItemTap(BuildContext context) {
    if (quotaStatus.errorMessage != null) {
      showDialog(
        context: context,
        builder: (ctx) => TitleContentDialog(
          title: t(ctx)!.quotaExceeded,
          content: quotaStatus.errorMessage!,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: [
          if (config.live.enabled)
            _PublishModalItem(
              icon: LucideIcons.radioTower,
              title: t(context)!.goLive,
              enabled: false,
              onTap: () {
                Navigator.of(context).pop();
                showUnavailableFeatureDialog(context);
              },
            ),
          _PublishModalItem(
            icon: LucideIcons.uploadCloud,
            title: t(context)!.uploadFile,
            enabled: quotaStatus.hasQuota,
            onTap: () {
              if (quotaStatus.hasQuota) {
                Navigator.of(context).pop();
                onVideoSelection(ImageSource.gallery);
              } else {
                Navigator.of(context).pop();
                _handleDisabledItemTap(context);
              }
            },
          ),
          _PublishModalItem(
            icon: LucideIcons.video,
            title: t(context)!.recordAVideo,
            enabled: quotaStatus.hasQuota,
            onTap: () {
              if (quotaStatus.hasQuota) {
                Navigator.of(context).pop();
                onVideoSelection(ImageSource.camera);
              } else {
                Navigator.of(context).pop();
                _handleDisabledItemTap(context);
              }
            },
          ),
          if (config.import.videos.http.enabled)
            _PublishModalItem(
              icon: LucideIcons.link,
              title: t(context)!.importFromUrl,
              enabled: false,
              onTap: () {
                Navigator.of(context).pop();
                showUnavailableFeatureDialog(context);
              },
            ),
        ],
      ),
    );
  }
}

class _PublishModalItem extends StatelessWidget {
  const _PublishModalItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.enabled = true,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) {
      return GestureDetector(
        onTap: onTap,
        child: ListTile(
          enabled: false,
          leading: Icon(icon),
          title: Text(title),
        ),
      );
    }

    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }
}

// ============================================================================
// QUOTA CHECKER
// ============================================================================
class _QuotaChecker {
  const _QuotaChecker._();

  /// Mutualise tout : récupère l’utilisateur + quota + calculs
  static Future<_QuotaInfoModel> computeQuota(WidgetRef ref) async {
    final results = await Future.wait([
      ref.read(myUserProvider.future),
      ref.read(userDatasourceProvider).getMyUserUsedQuota(),
    ]);

    final user = results[0] as User;
    final used = results[1] as Map<String, dynamic>;

    final total = user.videoQuota;
    final daily = user.videoQuotaDaily;

    final usedTotal = used['videoQuotaUsed'] as int;
    final usedDaily = used['videoQuotaUsedDaily'] as int;

    final isUnlimitedTotal = total == -1;
    final isUnlimitedDaily = daily == -1;

    final remainingTotal = isUnlimitedTotal ? 0 : max(0, total - usedTotal);
    final remainingDaily = isUnlimitedDaily ? 0 : max(0, daily - usedDaily);

    return _QuotaInfoModel(
      remainingTotal: remainingTotal,
      remainingDaily: remainingDaily,
      isUnlimitedTotal: isUnlimitedTotal,
      isUnlimitedDaily: isUnlimitedDaily,
    );
  }

  /// Utilisé avant ouverture du modal
  static Future<_QuotaStatus> getQuotaStatus(
    WidgetRef ref,
    BuildContext context,
  ) async {
    try {
      final info = await computeQuota(ref);

      if (!info.hasAnyQuota && context.mounted) {
        return _QuotaStatus(
          hasQuota: false,
          errorMessage: t(context)!.yourQuotaIsExhausted,
        );
      }

      return const _QuotaStatus(hasQuota: true);
    } catch (e) {
      return const _QuotaStatus(hasQuota: true); // fallback safe
    }
  }

  /// Utilisé avant upload
  static Future<bool> checkQuota({
    required BuildContext context,
    required WidgetRef ref,
    required int fileSize,
  }) async {
    try {
      final info = await computeQuota(ref);

      if (!info.canUpload(fileSize)) {
        if (context.mounted) {
          String msg;

          if (!info.isUnlimitedDaily && fileSize > info.remainingDaily) {
            msg = t(context)!.exceededDailyQuotaMessage(
              humanFileSize(fileSize),
              humanFileSize(info.remainingDaily),
            );
          } else {
            msg = t(context)!.exceededQuotaMessage(
              humanFileSize(fileSize),
              humanFileSize(info.remainingTotal),
            );
          }

          showDialog(
            context: context,
            builder: (ctx) => TitleContentDialog(
              title: t(context)!.quotaExceeded,
              content: msg,
            ),
          );
        }
        return false;
      }

      return true;
    } catch (e) {
      return true; // fallback safe
    }
  }
}
