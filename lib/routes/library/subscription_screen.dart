import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class ChannelSubscriptionsScreen extends ConsumerWidget {
  const ChannelSubscriptionsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.mySubscriptions),
        actions: const [AccountAction()],
      ),
      body: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) {
          return VideoChannelListView(
            account: account,
            fetchVideoChannels: ref
                .read(subscriptionDatasourceProvider)
                .fetchChannelSubscriptions,
          );
        },
      ),
    );
  }
}
