import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/comments/comment_model.dart';
import 'package:peertube/shared/shared.dart';

class CommentInput extends ConsumerStatefulWidget {
  final Future<VideoCommentThread> Function(String commentText) onSend;

  const CommentInput({required this.onSend, super.key});

  @override
  ConsumerState<CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends ConsumerState<CommentInput> {
  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Form(
        key: _formKey,
        child: Row(
          children: [
            AsyncValueWidget(
              value: ref.watch(currentConnectedAccountProvider),
              dataBuilder: (account) {
                return AvatarBuilder(
                  host: '',
                  name: account.displayName,
                  size: 48,
                  avatarUrl: account.avatarUrl,
                  borderRadius: 25.0,
                );
              },
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomTextFormField(
                controller: _controller,
                hintText: t(context)!.addComment,
                maxLines: 3,
                isRequired: true,
              ),
            ),
            IconButton(
              icon: const Icon(LucideIcons.send),
              onPressed: () async {
                if (_formKey.currentState?.validate() == true) {
                  final commentText = _controller.text;
                  try {
                    await widget.onSend(commentText);
                    _controller.clear();
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            t(context)!.errorCommentNotPublished(e.toString()),
                          ),
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                      );
                    }
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
