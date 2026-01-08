import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel_miniature.dart';
import 'package:peertube/features/channel/channel_model.dart';
import 'package:peertube/features/channel/channel_providers.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/subscription/subscription_providers.dart';
import 'package:peertube/shared/shared.dart';

class VideoChannelListView extends ConsumerStatefulWidget {
  final Future<List<VideoChannelDetails>> Function(ChannelParams params)
  fetchVideoChannels;
  final ChannelParams params;
  final bool isHorizontal;
  final bool wantKeepAlive;
  final BasePlatform? platform;
  final ConnectedAccountSQL account;
  final bool showSubscribeButton;
  final bool showManageButton;

  const VideoChannelListView({
    super.key,
    required this.fetchVideoChannels,
    this.platform,
    this.params = const ChannelParams(),
    this.isHorizontal = false,
    this.wantKeepAlive = false,
    this.showSubscribeButton = true,
    this.showManageButton = false,
    required this.account,
  });

  @override
  ConsumerState<VideoChannelListView> createState() =>
      _VideoChannelListViewState();
}

class _VideoChannelListViewState extends ConsumerState<VideoChannelListView>
    with AutomaticKeepAliveClientMixin<VideoChannelListView> {
  final int _pageSize = 15;

  late final _pagingController = PagingController<int, VideoChannelDetails>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) => _fetchPage(pageKey),
  );

  final Map<String, bool> _subscriptionMap = {};

  @override
  bool get wantKeepAlive => widget.wantKeepAlive;

  Future<List<VideoChannelDetails>> _fetchPage(int pageKey) async {
    final newItems = await widget.fetchVideoChannels(
      widget.params.copyWith(
        start: (pageKey - 1) * _pageSize,
        count: _pageSize,
      ),
    );

    if (!mounted) return [];

    if (!widget.account.isLocal && widget.showSubscribeButton) {
      final subscriptionHandles = newItems
          .map((item) => '${item.name}@${item.host}')
          .toList();

      final subscriptionsMap = await ref
          .read(subscriptionDatasourceProvider)
          .checkSubscription(subscriptionHandles);

      _subscriptionMap.addAll(subscriptionsMap);
    }

    return newItems;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    Future<void> refresh() async {
      _subscriptionMap.clear();
      _pagingController.refresh();
    }

    return !widget.isHorizontal
        ? Semantics(
            label: t(context)!.videoList,
            onTap: refresh,
            onTapHint: t(context)!.refreshList,
            child: RefreshIndicator(
              onRefresh: refresh,
              child: PagingListener(
                controller: _pagingController,
                builder: (context, state, fetchNextPage) {
                  return PagedListView<int, VideoChannelDetails>(
                    state: state,
                    fetchNextPage: fetchNextPage,
                    builderDelegate: PagedChildBuilderDelegate<VideoChannelDetails>(
                      itemBuilder: (context, item, index) =>
                          VideoChannelMiniature(
                            videoChannel: item,
                            host: ref
                                .read(networkServiceProvider)
                                .getHostWithAccount(widget.account),
                            platform: widget.platform,
                            isSubscribed: widget.account.isLocal
                                ? null
                                : _subscriptionMap['${item.name}@${item.host}'],
                            showManageButton: widget.showManageButton,
                            onDelete: () async {
                              if (state.items != null &&
                                  state.items!.length > 1) {
                                await ref
                                    .read(videoChannelDatasourceProvider)
                                    .deleteVideoChannel(
                                      '${item.name}@${item.host}',
                                    );
                                refresh();
                              } else {
                                CustomSnackbar.show(
                                  context,
                                  message: t(context)!.lastChannelDeletionError,
                                  isSuccess: false,
                                );
                              }
                            },
                          ),
                      noItemsFoundIndicatorBuilder: (_) =>
                          const SizedBox.shrink(),
                    ),
                  );
                },
              ),
            ),
          )
        : Column(
            children: [
              SizedBox(
                height: 200,
                child: PagingListener(
                  controller: _pagingController,
                  builder: (context, state, fetchNextPage) {
                    return PagedListView<int, VideoChannelDetails>(
                      state: state,
                      fetchNextPage: fetchNextPage,
                      scrollDirection: Axis.horizontal,
                      builderDelegate:
                          PagedChildBuilderDelegate<VideoChannelDetails>(
                            itemBuilder: (context, item, index) =>
                                VideoChannelMiniature(
                                  videoChannel: item,
                                  host: widget.account.isLocal
                                      ? item.host
                                      : widget.account.host,
                                  platform: widget.platform,
                                  isSubscribed: widget.account.isLocal
                                      ? null
                                      : _subscriptionMap['${item.name}@${item.host}'],
                                ),
                            noItemsFoundIndicatorBuilder: (_) =>
                                const SizedBox.shrink(),
                          ),
                    );
                  },
                ),
              ),
            ],
          );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
