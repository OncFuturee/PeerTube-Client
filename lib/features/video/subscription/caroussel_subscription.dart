import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/notification/notification.dart';
import 'package:peertube/features/video/subscription/subscription_providers.dart';
import 'package:peertube/shared/shared.dart';

class CarousselSubscription extends ConsumerWidget {
  final ConnectedAccountSQL account;

  const CarousselSubscription({super.key, required this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSubscriptions = ref.watch(asyncSubscriptionProvider);

    return AsyncValueWidget(
      value: asyncSubscriptions,
      errorBuilder: (error, stackTrace, context) => SizedBox.shrink(),
      dataBuilder: (subscriptions) => subscriptions.isNotEmpty
          ? SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: subscriptions.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const SizedBox(width: 8.0);
                  } else if (index <= subscriptions.length) {
                    final subscription = subscriptions[index - 1];
                    return CarousselSubscriptionItem(
                      subscription: subscription,
                      host: account.host,
                    );
                  } else {
                    return Container(
                      width: 50,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 10.0,
                      ),
                      child: InkWell(
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).push('/library/my-subscriptions');
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(LucideIcons.arrowRight),
                            SizedBox(height: 4),
                            Text(
                              t(context)!.seeAll,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                },
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(left: 18.0),
              child: Text(t(context)!.noResult),
            ),
    );
  }
}

class CarousselSubscriptionItem extends ConsumerWidget {
  final VideoChannelDetails subscription;
  final String host;

  const CarousselSubscriptionItem({
    super.key,
    required this.subscription,
    required this.host,
  });

  @override
  Widget build(context, ref) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(
          context,
        ).push('/video-channel/${subscription.name}@${subscription.host}');
      },
      child: Stack(
        children: [
          Container(
            width: 50,
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
            child: Column(
              children: [
                AvatarBuilder(
                  host: host,
                  name: subscription.displayName,
                  actorImageList: subscription.avatars.isNotEmpty
                      ? subscription.avatars
                      : null,
                  size: 50.0,
                  isDark: true,
                  borderWidth: 2.0,
                  borderRadius: 4.0,
                ),
                Text(
                  subscription.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10),
                ),
              ],
            ),
          ),
          Positioned(
            top: 55,
            right: 12,
            child: NotificationBubble(
              offstage: ref
                  .watch(
                    notificationFromVideoChannelSubscriptionProvider(
                      subscription.id,
                    ),
                  )
                  .isEmpty,
            ),
          ),
        ],
      ),
    );
  }
}
