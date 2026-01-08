import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:readmore/readmore.dart';

class AccountScreen extends ConsumerWidget {
  final String name;

  const AccountScreen({super.key, required this.name});

  @override
  Widget build(context, ref) {
    final asyncAccountDetails = ref.watch(accountDetailsProvider(name));
    final asyncConfig = asyncAccountDetails.when(
      data: (accountDetails) =>
          ref.watch(configServerProvider(host: accountDetails.host)),
      loading: () => const AsyncValue.loading(),
      error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
    );

    final asyncPlatform = asyncAccountDetails.when(
      data: (account) => ref.watch(platformProvider(account.host)),
      loading: () => const AsyncValue.loading(),
      error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
    );

    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (connectedAccount) {
        late String host;
        if (connectedAccount.isLocal) {
          host = ref.watch(currentPlatformNonNullableProvider).host;
        } else {
          host = connectedAccount.host;
        }
        return TabbedPageScaffold(
          appBar: AppBar(
            title: ContextualAppBarTitle(),
            titleSpacing: 0,
            actions: const [AccountAction()],
          ),
          headerContent: AsyncValueWidget(
            value: asyncAccountDetails,
            dataBuilder: (accountDetails) {
              bool isLocal =
                  (ref
                          .watch(currentPlatformNonNullableProvider)
                          .host
                          .contains(accountDetails.host) &&
                      connectedAccount.isLocal) ||
                  connectedAccount.host == accountDetails.host;
              bool isMyAccount =
                  isLocal && connectedAccount.username == accountDetails.name;

              final colorScheme = Theme.of(context).colorScheme;
              final textTheme = Theme.of(context).textTheme;
              return Stack(
                children: [
                  Positioned(
                    top: -630,
                    left: -200,
                    child: Container(
                      width: 800,
                      height: 700,
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  if (!isMyAccount)
                    Positioned(
                      right: 18,
                      top: 18,
                      child: AsyncValueWidget(
                        value: ref.watch(currentConnectedAccountProvider),
                        dataBuilder: (account) => CircleAvatar(
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          child: IconButton(
                            onPressed: () => GoRouter.of(context).push(
                              '/report/accounts/${accountDetails.id}?host=${ref.watch(currentPlatformNonNullableProvider).host}&accountName=${accountDetails.name}',
                            ),
                            icon: const Icon(LucideIcons.flag),
                          ),
                        ),
                      ),
                    ),
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        AvatarBuilder(
                          host: host,
                          name: accountDetails.displayName,
                          size: 96,
                          borderRadius: 50,
                          actorImageList: accountDetails.avatars,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Column(
                            children: [
                              Text(
                                accountDetails.displayName,
                                style: textTheme.headlineLarge,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                '@${accountDetails.name}',
                                style: textTheme.displaySmall!.copyWith(
                                  color: colorScheme.onSecondary,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (accountDetails.description != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: ReadMoreText(
                              accountDetails.description!,
                              style: TextStyle(
                                fontSize: 14,
                                color: colorScheme.onSecondary,
                              ),
                              trimMode: TrimMode.Line,
                              trimLines: 2,
                              trimCollapsedText: t(context)!.showMore,
                              trimExpandedText: '\n${t(context)!.showLess}',
                              moreStyle: textTheme.displayMedium!.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                decoration: TextDecoration.underline,
                              ),
                              lessStyle: textTheme.displayMedium!.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        const SizedBox(height: 8),
                        if (!isLocal)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: AsyncValueWidget(
                              value: asyncConfig,
                              dataBuilder: (config) => PlatformBannerFromConfig(
                                host: accountDetails.host,
                                config: config,
                                entityType: PlatformBannerEntityType.account,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          tabTitles: [
            ChannelsTabTitle(accountName: name),
            VideosTabTitle(accountName: name),
          ],
          tabViews: [
            AsyncValueWidget(
              value: asyncPlatform,
              dataBuilder: (platform) => VideoChannelListView(
                platform: platform,
                account: connectedAccount,
                showSubscribeButton: false,
                fetchVideoChannels: (ChannelParams params) {
                  return ref
                      .read(accountDatasourceProvider)
                      .fetchVideoChannels(name, commonParams: params);
                },
              ),
            ),
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      // Padding(
                      //   padding: const EdgeInsets.all(16.0),
                      //   child: Row(
                      //     children: [
                      //       Container(
                      //         decoration: BoxDecoration(
                      //           border: Border.all(
                      //             color: Theme.of(context)
                      //                 .colorScheme
                      //                 .surfaceContainerHighest,
                      //           ),
                      //           shape: BoxShape.circle,
                      //         ),
                      //         child: IconButton(
                      //           onPressed: () => {},
                      //           icon: const Icon(
                      //             LucideIcons.settings2,
                      //             semanticLabel: 'Filter',
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(
                      //         width: 8.0,
                      //       ),
                      //       const Expanded(
                      //         child: CustomTextField(
                      //           labelText: 'Search on',
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
                VideoList(
                  videoFetcher: VideoFetcher(
                    fetch: (pageKey, pageSize) => ref
                        .read(videoServiceProvider)
                        .getAccountVideos(name, pageKey, pageSize),
                  ),
                  host: host,
                  listType: VideoListType.sliverList,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class ChannelsTabTitle extends ConsumerWidget {
  final String accountName;

  const ChannelsTabTitle({required this.accountName, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTotalChannels = ref.watch(
      totalVideoChannelsProvider(accountName),
    );
    final locale = ref.watch(myLocaleProvider).languageCode;
    return asyncTotalChannels.when(
      data: (channelsCount) => TabTitle(
        title: t(context)!.totalChannels(
          NumberFormat.decimalPattern(locale).format(channelsCount),
        ),
      ),
      loading: () => TabTitle(title: t(context)!.channels),
      error: (_, _) => TabTitle(title: t(context)!.channels),
    );
  }
}

class VideosTabTitle extends ConsumerWidget {
  final String accountName;

  const VideosTabTitle({required this.accountName, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTotalVideos = ref.watch(
      totalDataProvider('/accounts/$accountName/videos'),
    );
    final locale = ref.watch(myLocaleProvider).languageCode;
    return asyncTotalVideos.when(
      data: (videosCount) => TabTitle(
        title: t(
          context,
        )!.totalVideos(NumberFormat.decimalPattern(locale).format(videosCount)),
      ),
      loading: () => TabTitle(title: t(context)!.videos),
      error: (_, _) => TabTitle(title: t(context)!.videos),
    );
  }
}
