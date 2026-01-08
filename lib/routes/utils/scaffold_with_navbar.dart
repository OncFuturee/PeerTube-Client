import 'dart:io';

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:peertube/features/notification/notification.dart';
import 'package:peertube/features/video/miniplayer/miniplayer.dart';
import 'package:peertube/features/video/player/video_player_providers.dart';
import 'package:peertube/main.dart';
import 'package:peertube/shared/shared.dart';

const double playerMinHeight = 60.0;

final ValueNotifier<double> playerExpandProgress = ValueNotifier<double>(
  playerMinHeight,
);

class ScaffoldWithNavbar extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavbar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ref.watch(invalidVersionProvider)) {
        showDialog(
          context: context,
          builder: (context) => TitleContentDialog(
            title: t(context)!.unsupportedVersion,
            content: t(context)!.yourDeviceIsNotOfficiallySupported,
            secondContent: Platform.isAndroid
                ? t(
                    context,
                  )!.weRecommendUsingAndroidMinVersion(ANDROID_MIN_VERSION)
                : t(context)!.weRecommendUsingiOSMinVersion(IOS_MIN_VERSION),
          ),
        );
        ref.read(invalidVersionProvider.notifier).state = false;
      }
    });
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      blockUserActions: true,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: Container(
            color: colorScheme.surfaceContainerLowest,
            child: navigationShell,
          ),
          bottomNavigationBar:
              ref.watch(currentOrientationProvider) == Orientation.landscape ||
                  ref.watch(isFullScreenProvider)
              ? null
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PeerTubeMiniPlayer(),
                    OfflineBanner(),
                    CustomBottomNavigationBar(navigationShell: navigationShell),
                  ],
                ),
        ),
      ),
    );
  }
}

class CustomBottomNavigationBar extends ConsumerWidget {
  const CustomBottomNavigationBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(context, ref) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: navigationShell.currentIndex,
      onTap: (index) {
        ref.read(sharedUtilityProvider).setLastSectionViewed(index);
        navigationShell.goBranch(index, initialLocation: true);
      },
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: BottomNavigationBarIcon(
            assetName: 'assets/icons/explore.svg',
            label: t(context)!.explore,
          ),
          activeIcon: BottomNavigationBarIcon(
            assetName: 'assets/icons/explore_selected.svg',
            label: t(context)!.explore,
            isSelected: true,
          ),
          label: t(context)!.explore,
        ),
        BottomNavigationBarItem(
          icon: BottomNavigationBarIcon(
            assetName: 'assets/icons/library.svg',
            label: t(context)!.library,
            showNotification: ref.watch(hasNewVideoFromSubscriptionProvider),
          ),
          activeIcon: BottomNavigationBarIcon(
            assetName: 'assets/icons/library_selected.svg',
            label: t(context)!.library,
            isSelected: true,
            showNotification: ref.watch(hasNewVideoFromSubscriptionProvider),
          ),
          label: t(context)!.library,
        ),
        BottomNavigationBarItem(
          icon: BottomNavigationBarIcon(
            assetName: 'assets/icons/home.svg',
            label: t(context)!.platforms,
          ),
          activeIcon: BottomNavigationBarIcon(
            assetName: 'assets/icons/home_selected.svg',
            label: t(context)!.platforms,
            isSelected: true,
          ),
          label: t(context)!.platforms,
        ),
        BottomNavigationBarItem(
          icon: BottomNavigationBarIcon(
            assetName: 'assets/icons/creator.svg',
            label: t(context)!.creator,
          ),
          activeIcon: BottomNavigationBarIcon(
            assetName: 'assets/icons/creator_selected.svg',
            label: t(context)!.creator,
            isSelected: true,
          ),
          label: t(context)!.creator,
        ),
      ],
    );
  }
}

class BottomNavigationBarIcon extends StatelessWidget {
  final String assetName;
  final String label;
  final bool isSelected;
  final bool showNotification;

  const BottomNavigationBarIcon({
    super.key,
    required this.assetName,
    required this.label,
    this.isSelected = false,
    this.showNotification = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Offstage(
          offstage: !isSelected,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.surfaceContainer,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(3.0),
          child: Column(
            children: [
              SvgPicture(
                width: 24,
                SvgAssetLoader(
                  assetName,
                  colorMapper: CustomColorMapper(
                    baseColor: isSelected
                        ? colorScheme.onPrimary
                        : colorScheme.onSecondary,
                    accentColor: colorScheme.primary,
                  ),
                ),
              ),
              Text(
                label,
                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                  color: isSelected
                      ? colorScheme.onPrimary
                      : colorScheme.onSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 15,
          right: 10,
          child: NotificationBubble(
            offstage: !showNotification,
            borderColor: isSelected
                ? colorScheme.surfaceContainer
                : colorScheme.surface,
          ),
        ),
      ],
    );
  }
}
