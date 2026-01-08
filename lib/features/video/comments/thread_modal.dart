import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/video/comments/comment_input.dart';
import 'package:peertube/features/video/comments/comment_model.dart';
import 'package:peertube/features/video/comments/comment_providers.dart';
import 'package:peertube/features/video/comments/comment_tile.dart';

class CommentThreadModal extends ConsumerStatefulWidget {
  final VideoCommentThreadTree threadTree;
  final bool isLocalAccount;
  final VoidCallback? onRefresh;

  const CommentThreadModal({
    super.key,
    required this.threadTree,
    required this.isLocalAccount,
    this.onRefresh,
  });

  @override
  ConsumerState<CommentThreadModal> createState() => _CommentThreadModalState();
}

class _CommentThreadModalState extends ConsumerState<CommentThreadModal> {
  late List<VideoCommentThreadTree> _children;

  @override
  void initState() {
    super.initState();
    _children = List.from(widget.threadTree.children);
  }

  @override
  Widget build(context) {
    final colorScheme = Theme.of(context).colorScheme;
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return ListView(
          controller: scrollController,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 4.0,
              ),
              child: Stack(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.arrowLeft),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.symmetric(vertical: 18.0),
                      decoration: BoxDecoration(
                        color: colorScheme.onTertiary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            CommentTile(
              commentThread: widget.threadTree.comment,
              isLocalAccount: widget.isLocalAccount,
              index: 1,
              isParent: true,
              onDelete: (comment) async {
                await ref
                    .read(videoCommentDatasourceProvider)
                    .deleteThread(
                      videoId: widget.threadTree.comment.videoId,
                      commentId: comment.id,
                    );
                widget.onRefresh?.call();
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
            ),
            ..._children.map(
              (child) => Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: CommentTile(
                  commentThread: child,
                  isLocalAccount: widget.isLocalAccount,
                  index: 0,
                  onDelete: (comment) async {
                    await ref
                        .read(videoCommentDatasourceProvider)
                        .deleteThread(
                          videoId: widget.threadTree.comment.videoId,
                          commentId: comment.id,
                        );
                    widget.onRefresh?.call();
                    setState(() {
                      _children.removeWhere((c) => c.comment.id == comment.id);
                    });
                  },
                ),
              ),
            ),
            if (!widget.isLocalAccount && !widget.threadTree.comment.isDeleted)
              CommentInput(
                onSend: (commentText) async {
                  final newThread = await ref
                      .read(videoCommentDatasourceProvider)
                      .replyToThread(
                        videoId: widget.threadTree.comment.videoId,
                        commentId: widget.threadTree.comment.id,
                        text: commentText,
                      );

                  final newThreadTree = VideoCommentThreadTree(
                    comment: newThread,
                    children: [],
                  );
                  widget.onRefresh?.call();
                  setState(() {
                    _children.add(newThreadTree);
                  });
                  return newThread;
                },
              ),
          ],
        );
      },
    );
  }
}
