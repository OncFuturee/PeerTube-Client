import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/features/platform/platfrom_providers.dart';
import 'package:peertube/shared/shared.dart';

class PlatformMiniature extends ConsumerWidget {
  final PlatformJPT platformJPT;

  const PlatformMiniature({super.key, required this.platformJPT});

  @override
  Widget build(context, ref) {
    final theme = Theme.of(context);
    return Semantics(
      label: t(context)!.platformInstanceName(platformJPT.name),
      onTapHint: t(context)!.goToThisPlatform,
      child: GestureDetector(
        onTap: () async => await onTapPlatform(
          context,
          ref,
          version: platformJPT.version,
          name: platformJPT.name,
          host: platformJPT.host,
          avatarUrl: (platformJPT.avatars.isEmpty
              ? null
              : platformJPT.avatars[0].url),
        ),
        child: Container(
          margin: const EdgeInsets.only(right: 16.0),
          width: 220,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(6.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6.0),
                  topRight: Radius.circular(6.0),
                ),
                child: platformJPT.banners.isEmpty
                    ? const SizedBox.shrink()
                    : CustomCachedNetworkImage(
                        imageUrl: platformJPT.banners[0].url,
                        height: 59,
                      ),
              ),
              const SizedBox(height: 8.0),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      platformJPT.name,
                      style: theme.textTheme.headlineMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      platformJPT.shortDescription ?? '',
                      style: theme.textTheme.displayMedium!.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 8.0),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.youtube,
                          size: 15,
                          color: theme.colorScheme.onSecondary,
                        ),
                        const SizedBox(width: 4.0),
                        Expanded(
                          child: Text(
                            t(context)!.totalVideos(
                              NumberFormat.decimalPattern(
                                ref.watch(myLocaleProvider).languageCode,
                              ).format(platformJPT.totalLocalVideos),
                            ),
                            style: theme.textTheme.displayMedium!.copyWith(
                              color: theme.colorScheme.onSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4.0),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.users2,
                          size: 15,
                          color: theme.colorScheme.onSecondary,
                        ),
                        const SizedBox(width: 4.0),
                        Expanded(
                          child: Text(
                            t(context)!.totalUsers(
                              NumberFormat.decimalPattern(
                                ref.watch(myLocaleProvider).languageCode,
                              ).format(platformJPT.totalUsers),
                            ),
                            style: theme.textTheme.displayMedium!.copyWith(
                              color: theme.colorScheme.onSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> onTapPlatform(
  BuildContext context,
  WidgetRef ref, {
  required String version,
  required String name,
  required String host,
  String? avatarUrl,
}) async {
  bool showAgain = ref.read(showDialogGoPlatformProvider);

  if (compareVersions(version, PEERTUBE_MIN_VERSION) < 0) {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return TitleContentDialog(
          title: t(context)!.unableToConnect,
          content: t(context)!.versionTooOld,
        );
      },
    );
  } else if (!showAgain) {
    await handlePlatformUpdate(
      context,
      ref,
      name: name,
      host: host,
      avatarUrl: avatarUrl,
    );
  } else {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return PlatformDialog(
          version: version,
          name: name,
          host: host,
          avatarUrl: avatarUrl,
        );
      },
    );
  }
}

Future<bool> handlePlatformUpdate(
  BuildContext context,
  WidgetRef ref, {
  required String name,
  required String host,
  required String? avatarUrl,
}) async {
  final account = await ref.read(currentConnectedAccountProvider.future);
  bool success = true;
  if (context.mounted) {
    success = await ref
        .read(currentPlatformProvider.notifier)
        .updateCurrentPlatform(
          host: host,
          lastAccount: account,
          nextAccount: account,
        );
  }
  if (context.mounted) {
    if (success) {
      GoRouter.of(context).go('/');
    } else {
      await showPlatformNotRespondingDialog(context, name);
    }
  }
  return success;
}

Future<dynamic> showPlatformNotRespondingDialog(
  BuildContext context,
  String name,
) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return TitleContentDialog(
        title: t(context)!.unableToConnect,
        content: t(context)!.platformIsNotResponding(name),
      );
    },
  );
}

class PlatformDialog extends ConsumerWidget {
  final String version;
  final String name;
  final String host;
  final String? avatarUrl;

  const PlatformDialog({
    super.key,
    required this.version,
    required this.name,
    required this.host,
    this.avatarUrl,
  });

  @override
  Widget build(context, ref) {
    return CustomAlertDialog(
      icon: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SvgPicture.asset(
          width: 124,
          'assets/icons/explore_to_home.svg',
          fit: BoxFit.contain,
        ),
      ),
      title: t(context)!.redirection(name),
      textContent: t(context)!.redirectionPlatform(name),
      showAgain: ref.read(showDialogGoPlatformProvider),
      onShowAgain: (value) => ref
          .read(showDialogGoPlatformProvider.notifier)
          .update((_) => value ?? true),
      onConfirm: () async {
        await handlePlatformUpdate(
          context,
          ref,
          name: name,
          host: host,
          avatarUrl: avatarUrl,
        );
      },
    );
  }
}
