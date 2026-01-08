import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/shared/shared.dart';

final myChannelsScreenKeyProvider = StateProvider.autoDispose<Key>(
  (ref) => UniqueKey(),
);

class MyChannelsScreen extends ConsumerWidget {
  const MyChannelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(accountDatasourceProvider, (previous, next) {
      ref.invalidate(myChannelsScreenKeyProvider);
    });
    return Scaffold(
      key: ref.watch(myChannelsScreenKeyProvider),
      appBar: AppBar(
        title: Text(t(context)!.myChannels),
        actions: const [AccountAction()],
      ),
      body: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) {
          return Column(
            children: [
              Expanded(
                child: VideoChannelListView(
                  account: account,
                  fetchVideoChannels: (ChannelParams params) => ref
                      .read(accountDatasourceProvider)
                      .fetchVideoChannels(
                        account.username,
                        commonParams: params,
                      ),
                  showSubscribeButton: false,
                  showManageButton: true,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Theme.of(context).colorScheme.surfaceContainerLowest,
                    ],
                    stops: [0.0, 1.0],
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                child: CustomElevatedButton(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(LucideIcons.plus, size: 48),
                      ),
                      Text(t(context)!.newVideoChannel),
                    ],
                  ),
                  onPressed: () async {
                    await GoRouter.of(
                      context,
                    ).push('/creator/video-channels/create/general');

                    ref.invalidate(myChannelsScreenKeyProvider);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
