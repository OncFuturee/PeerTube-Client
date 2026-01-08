import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/video_list/video_fetcher.dart';
import 'package:peertube/features/video/video_list/video_miniature.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

enum VideoListType { listView, listViewHorizontal, sliverList }

class VideoList extends ConsumerStatefulWidget {
  final VideoFetcher videoFetcher;
  final bool showChannel;
  final bool wantKeepAlive;
  final String? host;
  final bool isOnSepiaSearch;
  final bool showNotificationBubble;
  final VideoListType listType;
  final StateProvider<int>? counterProvider;

  const VideoList({
    super.key,
    required this.videoFetcher,
    this.host,
    this.showChannel = true,
    this.wantKeepAlive = false,
    this.isOnSepiaSearch = false,
    this.showNotificationBubble = false,
    this.listType = VideoListType.listView,
    this.counterProvider,
  });

  @override
  ConsumerState<VideoList> createState() => _VideoListState();
}

class _VideoListState extends ConsumerState<VideoList>
    with AutomaticKeepAliveClientMixin<VideoList> {
  bool _isFetching = false;
  bool _isLastPage = false;
  int _totalVideosFetched = 0;
  final int _pageSize = 10;
  int _currentPage = 1;
  final List<Video> _videos = [];

  @override
  bool get wantKeepAlive => widget.wantKeepAlive;

  @override
  void initState() {
    super.initState();
    _fetchVideos();
  }

  @override
  void dispose() {
    _isFetching = false;
    super.dispose();
  }

  Future<void> _fetchVideos() async {
    if (_isFetching || !mounted) return;
    setState(() {
      _isFetching = true;
    });

    final newItems = await widget.videoFetcher.fetch(
      (_currentPage - 1) * _pageSize,
      _pageSize,
    );

    if (!mounted) return;
    setState(() {
      _videos.addAll(newItems);
      _totalVideosFetched += newItems.length;
      _currentPage++;
      _isFetching = false;
      _isLastPage = newItems.length < _pageSize;
    });
    if (widget.counterProvider != null) {
      ref.read(widget.counterProvider!.notifier).state = _totalVideosFetched;
    }
  }

  Future<void> _refresh() async {
    if (!mounted) return;
    setState(() {
      _isFetching = false;
      _isLastPage = false;
      _currentPage = 1;
      _videos.clear();
    });
    await _fetchVideos();
  }

  @override
  Widget build(BuildContext context) {
    final asyncConfig = ref.watch(currentConfigServerProvider);
    bool preferAuthorDisplayName = false;
    asyncConfig.when(
      data: (config) {
        preferAuthorDisplayName =
            config?.client.videos.miniature.preferAuthorDisplayName ?? false;
      },
      loading: () => preferAuthorDisplayName = false,
      error: (error, stack) => preferAuthorDisplayName = false,
    );
    super.build(context);

    final itemCount = _videos.length + 1;
    Widget loadMoreItemsBuilder(BuildContext context) {
      return Column(
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                t(context)!.totalVideosDisplayed(
                  NumberFormat.decimalPattern(
                    ref.read(myLocaleProvider).languageCode,
                  ).format(_totalVideosFetched),
                ),
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
              SizedBox(
                height: 48.0,
                width: 48.0,
                child: IconButton(
                  iconSize: 24.0,
                  icon: Icon(
                    LucideIcons.helpCircle,
                    semanticLabel: t(context)!.showInformation,
                  ),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return TitleContentDialog(
                        content: t(context)!.infiniteScrollingDescription1,
                        secondContent: t(
                          context,
                        )!.infiniteScrollingDescription2,
                        title: t(context)!.infiniteScrollingTitle,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _isFetching
              ? Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                )
              : !_isLastPage
              ? CustomElevatedButton(
                  onPressed: _fetchVideos,
                  child: Text(
                    t(context)!.showMoreVideos,
                    textAlign: TextAlign.center,
                  ),
                )
              : const SizedBox.shrink(),
          const SizedBox(height: 16),
        ],
      );
    }

    Widget buildItem(BuildContext context, int index) {
      if (_currentPage == 1 && _videos.isEmpty && _isFetching) {
        return VideoMiniatureListShimmer();
      }

      if (_videos.isEmpty && !_isFetching) {
        return const SizedBox.shrink();
      }

      if (index < _videos.length) {
        final video = _videos[index];
        return VideoMiniature(
          video: video,
          showChannel: widget.showChannel,
          isOnSepiaSearch: widget.isOnSepiaSearch,
          showNotificationBubble: widget.showNotificationBubble,
          host: widget.host ?? video.account.host,
          preferAuthorDisplayName: preferAuthorDisplayName,
        );
      } else {
        return loadMoreItemsBuilder(context);
      }
    }

    if (widget.listType == VideoListType.listViewHorizontal) {
      return SizedBox(
        height: !_isFetching && _totalVideosFetched == 0 ? 0 : 200,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: itemCount,
          itemBuilder: (BuildContext context, int index) {
            if (_currentPage == 1 && _videos.isEmpty && _isFetching) {
              return VideoMiniatureListShimmer(isHorizontal: true);
            }

            if (index < _videos.length) {
              final video = _videos[index];
              return VideoMiniature(
                video: video,
                hasPadding: true,
                isHorizontal: true,
                showChannel: widget.showChannel,
                isOnSepiaSearch: widget.isOnSepiaSearch,
                showNotificationBubble: widget.showNotificationBubble,
                host: widget.host ?? video.url.host,
                preferAuthorDisplayName: preferAuthorDisplayName,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      );
    } else if (widget.listType == VideoListType.sliverList) {
      return SliverList(
        delegate: SliverChildBuilderDelegate(buildItem, childCount: itemCount),
      );
    } else {
      return RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(itemCount: itemCount, itemBuilder: buildItem),
      );
    }
  }
}
