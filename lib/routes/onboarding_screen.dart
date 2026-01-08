import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:peertube/routes/explore/explore_screen.dart';
import 'package:peertube/shared/shared.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(context, ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Stack(
                    children: [
                      Center(
                        child: Image.asset(
                          'assets/what-is-peertube.png',
                          width: MediaQuery.of(context).size.height * 0.3,
                          semanticLabel: t(
                            context,
                          )!.illustrationOfDifferentPeertubePlatforms,
                        ),
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.2,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()
                                  ..scaleByDouble(-1.0, 1.0, -1.0, 1.0)
                                  ..rotateZ(6),
                                child: Image.asset(
                                  width:
                                      MediaQuery.of(context).size.height * 0.15,
                                  'assets/sepia/happy.png',
                                  semanticLabel: t(
                                    context,
                                  )!.sepiaPeertubeMascot,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  t(context)!.keepControlOverYourVideos,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    t(context)!.peertubeOnBoardingDescription,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: CustomElevatedButton(
                    onPressed: () {
                      ref.read(onboardingProvider.notifier).update((_) => true);
                      if (context.mounted) {
                        ref
                            .read(showOnboardingDialogProvider.notifier)
                            .update((_) => true);
                        GoRouter.of(context).go('/explore');
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture(
                            width: 24,
                            colorFilter: ColorFilter.mode(
                              colorScheme.onPrimary,
                              BlendMode.srcIn,
                            ),
                            SvgAssetLoader('assets/icons/explore_selected.svg'),
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              t(context)!.discoverContent,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.visible,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: TextButton(
                    onPressed: () {
                      ref.read(onboardingProvider.notifier).update((_) => true);
                      if (context.mounted) {
                        ref
                            .read(showLoginDialogProvider.notifier)
                            .update((_) => true);
                        GoRouter.of(context).go('/explore/platforms');
                      }
                    },
                    child: Text(
                      t(context)!.iKnowWhereToGo,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
