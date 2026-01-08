import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/rating/rating_enum.dart';
import 'package:peertube/features/video/rating/rating_providers.dart';

class RatingActions extends ConsumerWidget {
  final String videoUuid;
  final bool isUserLoggedIn;

  const RatingActions({
    super.key,
    required this.videoUuid,
    required this.isUserLoggedIn,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoRatingAsync = ref.watch(currentVideoRatingProvider);
    return videoRatingAsync.when(
      data: (videoRating) => _buildRatingRow(
        context,
        ref,
        likeIcon: videoRating.rating == Rating.like
            ? Icons.thumb_up
            : Icons.thumb_up_outlined,
        dislikeIcon: videoRating.rating == Rating.dislike
            ? Icons.thumb_down
            : Icons.thumb_down_outlined,
        likeLabel: videoRating.likes.toString(),
        dislikeLabel: videoRating.dislikes.toString(),
        onLikeTap: isUserLoggedIn
            ? () => ref
                  .read(currentVideoRatingProvider.notifier)
                  .updateRating(Rating.like)
            : null,
        onDislikeTap: isUserLoggedIn
            ? () => ref
                  .read(currentVideoRatingProvider.notifier)
                  .updateRating(Rating.dislike)
            : null,
      ),
      loading: () => _buildRatingRow(context, ref),
      error: (_, _) => _buildRatingRow(context, ref),
    );
  }

  Widget _buildRatingRow(
    BuildContext context,
    WidgetRef ref, {
    IconData likeIcon = Icons.thumb_up_outlined,
    IconData dislikeIcon = Icons.thumb_down_outlined,
    String likeLabel = '  ',
    String dislikeLabel = '',
    VoidCallback? onLikeTap,
    VoidCallback? onDislikeTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        _buildAction(
          context: context,
          icon: likeIcon,
          label: likeLabel,
          onTap: onLikeTap,
        ),
        _buildAction(
          context: context,
          icon: dislikeIcon,
          label: dislikeLabel,
          onTap: onDislikeTap,
        ),
      ],
    );
  }

  Widget _buildAction({
    required BuildContext context,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            shape: BoxShape.circle,
          ),
          child: IconButton(onPressed: onTap, icon: Icon(icon)),
        ),
        const SizedBox(width: 6.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
        const SizedBox(width: 16.0),
      ],
    );
  }
}
