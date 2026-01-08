import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:peertube/features/video/comments/comment_providers.dart';
import 'package:peertube/shared/shared.dart';

class CommentsTabTitle extends ConsumerWidget {
  final String videoUuid;

  const CommentsTabTitle({required this.videoUuid, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTotalComments = ref.watch(totalCommentsProvider(videoUuid));
    final locale = ref.watch(myLocaleProvider).languageCode;

    return asyncTotalComments.when(
      data: (channelsCount) => TabTitle(
        title: channelsCount == 0
            ? t(context)!.comments
            : t(context)!.totalComments(
                NumberFormat.decimalPattern(locale).format(channelsCount),
              ),
      ),
      loading: () => TabTitle(title: t(context)!.comments),
      error: (_, _) => TabTitle(title: t(context)!.comments),
    );
  }
}
