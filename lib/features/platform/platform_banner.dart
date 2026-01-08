import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/features/platform/platform_miniature.dart';
import 'package:peertube/shared/shared.dart';

enum PlatformBannerEntityType { channel, account }

class PlatformBanner extends ConsumerWidget {
  final String name;
  final String version;
  final String? bannerUrl;
  final String shortDescription;
  final String host;
  final List<ActorImage>? avatarActorImageList;
  final String? avatarUrl;
  final PlatformBannerEntityType? entityType;

  const PlatformBanner({
    required this.name,
    required this.version,
    this.bannerUrl,
    required this.shortDescription,
    required this.host,
    this.avatarActorImageList,
    this.avatarUrl,
    this.entityType,
    super.key,
  });

  @override
  Widget build(context, ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        children: [
          if (entityType != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  entityType == PlatformBannerEntityType.channel
                      ? t(context)!.videoChannelFederatedFromThisPlatform
                      : t(context)!.accountFederatedFromThisPlatform,
                ),
                IconButton(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) => TitleContentDialog(
                      title: t(context)!.federationInformationTitle,
                      content: t(context)!.federationInformationDescription(
                        entityType.toString().split('.').last,
                        name,
                        ref.watch(currentPlatformNonNullableProvider).name,
                      ),
                    ),
                  ),
                  icon: const Icon(LucideIcons.helpCircle),
                ),
              ],
            ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => onTapPlatform(
              context,
              ref,
              version: version,
              name: name,
              host: host,
              avatarUrl: avatarUrl,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(6.0),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8.0),
                ],
              ),
              child: Column(
                children: [
                  if (bannerUrl != null)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6.0),
                      ),
                      child: CustomCachedNetworkImage(imageUrl: bannerUrl!),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        AvatarBuilder(
                          host: host,
                          name: name,
                          size: 44,
                          actorImageList: avatarActorImageList,
                          avatarUrl: avatarUrl,
                          borderRadius: 16,
                          borderColor: Colors.transparent,
                          // borderWidth: 3,
                        ),
                        const SizedBox(width: 8.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: textTheme.headlineMedium!.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                shortDescription,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.displayMedium!.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PlatformBannerFromConfig extends ConsumerWidget {
  final String host;
  final ConfigServer config;
  final PlatformBannerEntityType? entityType;

  const PlatformBannerFromConfig({
    required this.host,
    required this.config,
    this.entityType,
    super.key,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final platform = config.instance;

    final bannerUrl = platform.banners == null || platform.banners!.isEmpty
        ? null
        : buildUri(
            host,
            getImagePathForSize(
              platform.banners!,
              MediaQuery.of(context).size.width,
            )!,
          ).toString();
    return PlatformBanner(
      name: platform.name,
      version: config.serverVersion,
      bannerUrl: bannerUrl,
      shortDescription: platform.shortDescription,
      host: host,
      avatarActorImageList: platform.avatars,
      entityType: entityType,
    );
  }
}

class PlatformBannerFromJPT extends ConsumerWidget {
  final PlatformJPT platformJPT;

  const PlatformBannerFromJPT({required this.platformJPT, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannerUrl = platformJPT.banners.isEmpty
        ? null
        : platformJPT.banners[0].url;
    final avatarUrl = platformJPT.avatars.isEmpty
        ? null
        : platformJPT.avatars[1].url;
    return PlatformBanner(
      bannerUrl: bannerUrl,
      version: platformJPT.version,
      name: platformJPT.name,
      shortDescription: platformJPT.shortDescription ?? '',
      host: platformJPT.host,
      avatarUrl: avatarUrl,
    );
  }
}
