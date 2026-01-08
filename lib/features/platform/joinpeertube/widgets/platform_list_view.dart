import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_providers.dart';
import 'package:peertube/features/platform/platform_banner.dart';
import 'package:peertube/shared/shared.dart';

class PlatformListView extends ConsumerStatefulWidget {
  final PlatformParams params;

  const PlatformListView({super.key, required this.params});

  @override
  ConsumerState<PlatformListView> createState() => _InstanceListViewState();
}

class _InstanceListViewState extends ConsumerState<PlatformListView> {
  static const _pageSize = 20;

  late final _pagingController = PagingController<int, PlatformJPT>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) => ref
        .read(joinpeertubeDatasourceProvider)
        .listPlatforms(
          widget.params.copyWith(
            start: (pageKey - 1) * _pageSize,
            count: _pageSize,
          ),
        ),
  );

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, PlatformJPT>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<PlatformJPT>(
            itemBuilder: (context, item, index) =>
                PlatformBannerFromJPT(platformJPT: item),
            noItemsFoundIndicatorBuilder: (context) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                Text(
                  t(context)!.noPlatformsFound,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 32),
                CustomElevatedButton(
                  onPressed: () =>
                      GoRouter.of(context).push('/explore/platforms/add'),
                  child: Text(t(context)!.addAPlatformWithItsUrl),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void didUpdateWidget(PlatformListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.params != widget.params) {
      _pagingController.refresh();
    }
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
