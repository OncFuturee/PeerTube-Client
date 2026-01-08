import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:markdown/markdown.dart' as md;

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/comments/comment_model.dart';
import 'package:peertube/features/video/comments/comment_providers.dart';
import 'package:peertube/features/video/comments/thread_modal.dart';
import 'package:peertube/shared/shared.dart';

class CommentTile extends ConsumerWidget {
  final dynamic commentThread;
  final bool isLocalAccount;
  final int index;
  final bool isParent;
  final VoidCallback? onRefresh;
  final Future<void> Function(VideoCommentThread comment)? onDelete;

  const CommentTile({
    super.key,
    required this.commentThread,
    required this.isLocalAccount,
    required this.index,
    this.isParent = false,
    this.onRefresh,
    this.onDelete,
  });

  @override
  Widget build(context, ref) {
    final VideoCommentThread comment = commentThread is VideoCommentThreadTree
        ? commentThread.comment
        : commentThread as VideoCommentThread;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final processedHtml = md.markdownToHtml(comment.text);
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(index % 2 == 0 ? 0 : 16),
          bottomLeft: Radius.circular(index % 2 == 0 ? 16 : 0),
        ),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: comment.account != null
                ? SizedBox(
                    width: 41,
                    height: 41,
                    child: AvatarBuilder(
                      host: ref.watch(currentPlatformNonNullableProvider).host,
                      name: comment.account!.displayName,
                      size: 41,
                      borderRadius: 25,
                      actorImageList: comment.account!.avatars,
                    ),
                  )
                : SizedBox.shrink(),
            trailing: comment.isDeleted
                ? null
                : AsyncValueWidget(
                    value: ref.watch(currentConnectedAccountProvider),
                    dataBuilder: (account) {
                      final isAuthor =
                          (comment.account != null &&
                          comment.account!.host == account.host &&
                          comment.account!.name == account.username);
                      return IconButton(
                        onPressed: () async {
                          if (isAuthor) {
                            if (onDelete != null) {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => CustomAlertDialog(
                                  title: t(context)!.confirmation,
                                  textContent: t(
                                    context,
                                  )!.doYouReallyWantToDeleteThisComment,
                                ),
                              );
                              if (confirm ?? false) {
                                try {
                                  await onDelete!(comment);
                                  onRefresh?.call();
                                } catch (e) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          t(context)!.errorCommentNotRemoved(
                                            e.toString(),
                                          ),
                                        ),
                                        backgroundColor: colorScheme.error,
                                      ),
                                    );
                                  }
                                }
                              }
                            }
                          } else {
                            GoRouter.of(context).push(
                              '/report/comments/${comment.id}?videoId=${comment.videoId}&host=${ref.watch(currentPlatformNonNullableProvider).host}',
                            );
                          }
                        },
                        icon: Icon(
                          isAuthor ? LucideIcons.trash : LucideIcons.flag,
                        ),
                      );
                    },
                  ),
            title: Text(
              comment.isDeleted
                  ? t(context)!.deleted
                  : comment.account?.displayName ?? '',
              style: textTheme.headlineMedium,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      timeago(comment.createdAt, context),
                      style: textTheme.displaySmall!.copyWith(
                        color: colorScheme.onSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (comment.isDeleted)
            Text(
              t(context)!.thisCommentHasBeenDeleted,
              style: textTheme.displayMedium!.copyWith(
                fontStyle: FontStyle.italic,
              ),
            )
          else
            CustomHtmlWidget(rawHtml: processedHtml),
          if ((!isParent && comment.totalReplies > 0) ||
              (!isParent && !isLocalAccount && !comment.isDeleted)) ...[
            const SizedBox(width: 16),
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2.0),
                  child: Icon(LucideIcons.messageSquare, size: 16),
                ),
                SizedBox(width: 6),
                UnderlinedTextButton(
                  onPressed: () async {
                    final threadTree = (commentThread is VideoCommentThreadTree)
                        ? (commentThread as VideoCommentThreadTree)
                        : await ref
                              .read(videoCommentDatasourceProvider)
                              .fetchThread(comment.videoId, comment.id);

                    if (context.mounted) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => CommentThreadModal(
                          threadTree: threadTree,
                          isLocalAccount: isLocalAccount,
                          onRefresh: onRefresh,
                        ),
                      );
                    }
                  },
                  text: comment.totalReplies == 0
                      ? 'Reply'
                      : comment.totalReplies == 1
                      ? t(context)!.oneReply
                      : t(context)!.totalReplies(comment.totalReplies),
                  textStyle: textTheme.displayLarge!,
                  alignment: Alignment.centerLeft,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
