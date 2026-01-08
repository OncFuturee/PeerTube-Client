import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/connected_account/connected_account_providers.dart';
import 'package:peertube/features/user/user.dart';

import 'package:peertube/routes/settings/settings_screen.dart';
import 'package:peertube/routes/settings/video_settings_providers.dart';
import 'package:peertube/shared/shared.dart';

class VideoSettingsScreen extends ConsumerWidget {
  final bool isDarkTheme = false;

  const VideoSettingsScreen({super.key});

  @override
  Widget build(context, ref) {
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.videoSettings)),
      body: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) {
          return account.isLocal
              ? _buildSettingsList(
                  context,
                  ref,
                  autoPlaySwitchValue: ref.watch(localAutoPlayVideoProvider),
                  onAutoPlaySwitchChanged: (value) => ref
                      .read(localAutoPlayVideoProvider.notifier)
                      .update((_) => value),
                )
              : AsyncValueWidget(
                  value: ref.watch(myUserProvider),
                  dataBuilder: (user) {
                    return _buildSettingsList(
                      context,
                      ref,
                      autoPlaySwitchValue: ref.watch(userAutoPlayVideoProvider),
                      onAutoPlaySwitchChanged: (value) async {
                        try {
                          ref
                              .read(userAutoPlayVideoProvider.notifier)
                              .update((_) => value);
                          await ref
                              .read(userServiceProvider)
                              .updateAutoPlayVideo(value);
                          if (context.mounted) {
                            CustomSnackbar.show(
                              context,
                              message: t(context)!.autoPlayVideoSettingUpdated,
                              isSuccess: true,
                            );
                          }
                        } catch (e) {
                          ref
                              .read(userAutoPlayVideoProvider.notifier)
                              .update((_) => !value);
                          if (context.mounted) {
                            CustomSnackbar.show(
                              context,
                              message: t(
                                context,
                              )!.failedToUpdateAutoPlayVideoSetting,
                              isSuccess: false,
                            );
                          }
                        }
                      },
                    );
                  },
                );
        },
      ),
    );
  }

  Widget _buildSettingsList(
    BuildContext context,
    WidgetRef ref, {
    required bool autoPlaySwitchValue,
    required ValueChanged<bool> onAutoPlaySwitchChanged,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            t(context)!.contentSettings,
            style: textTheme.displayMedium!.copyWith(
              color: colorScheme.onSecondaryContainer,
            ),
          ),
        ),
        buildSettingItem(
          context,
          icon: LucideIcons.globe,
          title: t(context)!.contentLanguages,
          subtitle: t(context)!.contentLanguagesDescription,
          openNewPage: true,
          onTap: () => GoRouter.of(context).push('/settings/languages'),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            t(context)!.playbackSettings,
            style: textTheme.displayMedium!.copyWith(
              color: colorScheme.onSecondaryContainer,
            ),
          ),
        ),
        buildSettingItem(
          context,
          icon: LucideIcons.play,
          title: t(context)!.automaticallyPlayVideos,
          subtitle: t(context)!.automaticallyPlayVideosDescription,
          switchValue: autoPlaySwitchValue,
          onSwitchChanged: onAutoPlaySwitchChanged,
        ),
        // Uncomment to add more settings
        // buildSettingItem(
        //   context,
        //   icon: LucideIcons.listVideo,
        //   title: 'Automatically start playing the next video',
        //   subtitle: 'When a video ends, follow up with the next suggested video.',
        //   switchValue: ref.watch(autoPlayNextVideoProvider),
        //   onSwitchChanged: (value) =>
        //       ref.read(autoPlayNextVideoProvider.notifier).update((_) => value),
        // ),
      ],
    );
  }
}
