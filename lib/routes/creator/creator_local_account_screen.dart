import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/shared/shared.dart';

class CreatorLocalAccountScreen extends ConsumerWidget {
  const CreatorLocalAccountScreen({super.key});

  @override
  Widget build(context, ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.loginRequired),
        actions: const [AccountAction()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/sepia/pointing.png',
              height: 150.0,
              semanticLabel: t(context)!.sepiaPointing,
            ),
            const SizedBox(height: 20.0),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.03,
              ),
              child: Text(
                t(context)!.createVideosLocalAccountMessage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 20.0),

            CustomElevatedButton(
              onPressed: () {
                ref.read(showLoginDialogProvider.notifier).update((_) => true);
                GoRouter.of(context).go('/explore/platforms');
              },
              child: Text(
                t(context)!.logInToAPlatform,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20.0),

            TextButton(
              onPressed: () {
                GoRouter.of(context).go('/explore');
              },
              child: Text(
                t(context)!.backToExplore,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
