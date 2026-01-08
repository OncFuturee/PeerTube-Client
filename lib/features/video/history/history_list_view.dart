import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video_list/video_miniature.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class HistoryListView extends ConsumerStatefulWidget {
  final Future<List<Video>> Function(int pageKey, int pageSize) fetchPage;
  final bool wantKeepAlive;
  final StateProvider<bool>? refreshTriggerProvider;

  const HistoryListView({
    super.key,
    required this.fetchPage,
    this.wantKeepAlive = false,
    this.refreshTriggerProvider,
  });

  @override
  ConsumerState<HistoryListView> createState() => _HistoryListViewState();
}

class _HistoryListViewState extends ConsumerState<HistoryListView>
    with AutomaticKeepAliveClientMixin<HistoryListView> {
  static const _pageSize = 20;
  late final _pagingController = PagingController<int, Video>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) =>
        widget.fetchPage((pageKey - 1) * _pageSize, _pageSize),
  );

  final Set<int> _deletedIds = {};

  @override
  bool get wantKeepAlive => widget.wantKeepAlive;

  Future<void> _refresh() async {
    setState(() {
      _deletedIds.clear();
    });
    _pagingController.refresh();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.refreshTriggerProvider != null) {
      ref.listen<bool>(widget.refreshTriggerProvider!, (previous, next) {
        if (next) {
          _refresh();
          ref.read(widget.refreshTriggerProvider!.notifier).state = false;
        }
      });
    }

    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) {
        return Semantics(
          label: t(context)!.videoList,
          onTap: _refresh,
          onTapHint: t(context)!.refreshList,
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: PagingListener(
              controller: _pagingController,
              builder: (context, state, fetchNextPage) {
                return PagedListView<int, Video>(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: PagedChildBuilderDelegate<Video>(
                    itemBuilder: (context, item, index) {
                      return Offstage(
                        offstage: _deletedIds.contains(item.id),
                        child: VideoMiniature(
                          video: item,
                          showChannel: true,
                          isOnSepiaSearch: false,
                          host: account.host,
                          onDelete: () {
                            setState(() {
                              _deletedIds.add(item.id);
                            });
                          },
                        ),
                      );
                    },
                    noItemsFoundIndicatorBuilder: (_) =>
                        const SizedBox.shrink(),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
