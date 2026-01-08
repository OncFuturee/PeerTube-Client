import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:peertube/features/video/comments/comment_input.dart';
import 'package:peertube/features/video/comments/comment_model.dart';
import 'package:peertube/features/video/comments/comment_providers.dart';
import 'package:peertube/features/video/comments/comment_tile.dart';
import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoCommentListView extends ConsumerStatefulWidget {
  final CommentParams params;
  final bool isLocalAccount;
  final VideoDetails videoDetails;

  const VideoCommentListView({
    super.key,
    required this.params,
    required this.isLocalAccount,
    required this.videoDetails,
  });

  @override
  ConsumerState<VideoCommentListView> createState() => _InstanceListViewState();
}

class _InstanceListViewState extends ConsumerState<VideoCommentListView> {
  static const _pageSize = 20;
  VideoDetails get _videoDetails => widget.videoDetails;
  late final _pagingController = PagingController<int, VideoCommentThread>(
    getNextPageKey: (state) => getNextPageKey(state, _pageSize),
    fetchPage: (pageKey) async {
      if (mounted) {
        final threads = await ref
            .read(videoCommentDatasourceProvider)
            .fetchThreads(
              _videoDetails.uuid,
              commonParams: widget.params.copyWith(
                start: (pageKey - 1) * _pageSize,
                count: _pageSize,
              ),
            );
        return threads
            .where((item) => (!item.isDeleted || item.totalReplies > 0))
            .toList();
      } else {
        return [];
      }
    },
  );

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PagingListener(
          controller: _pagingController,
          builder: (context, state, fetchNextPage) {
            return PagedListView<int, VideoCommentThread>(
              padding: const EdgeInsets.only(bottom: 100),
              state: state,
              fetchNextPage: fetchNextPage,
              builderDelegate: PagedChildBuilderDelegate<VideoCommentThread>(
                itemBuilder: (_, item, index) => CommentTile(
                  commentThread: item,
                  isLocalAccount: widget.isLocalAccount,
                  index: index,
                  onDelete: (comment) async {
                    await ref
                        .read(videoCommentDatasourceProvider)
                        .deleteThread(
                          videoId: _videoDetails.id,
                          commentId: comment.id,
                        );
                  },
                  onRefresh: () {
                    _pagingController.refresh();
                    ref.invalidate(totalCommentsProvider(_videoDetails.uuid));
                  },
                ),
                noItemsFoundIndicatorBuilder: (context) =>
                    SingleChildScrollView(
                      child: Container(
                        padding: const EdgeInsets.all(16.0),
                        height: 200,
                        child: Text(t(context)!.noComments),
                      ),
                    ),
              ),
            );
          },
        ),
        if (!widget.isLocalAccount)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32, top: 100),
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: CustomElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        builder: (context) {
                          return Padding(
                            padding: EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 16,
                              bottom: MediaQuery.of(context).viewInsets.bottom,
                            ),
                            child: CommentInput(
                              onSend: (commentText) async {
                                final newThread = await ref
                                    .read(videoCommentDatasourceProvider)
                                    .createThread(
                                      videoId: _videoDetails.id,
                                      text: commentText,
                                    );

                                _pagingController.refresh();

                                ref.invalidate(
                                  totalCommentsProvider(_videoDetails.uuid),
                                );

                                if (context.mounted) Navigator.pop(context);
                                return newThread;
                              },
                            ),
                          );
                        },
                      );
                    },
                    child: Text(
                      t(context)!.comment,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  void didUpdateWidget(VideoCommentListView oldWidget) {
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
