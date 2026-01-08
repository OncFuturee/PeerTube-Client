import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/shared.dart';

class VideoCaptionsChaptersSection extends StatelessWidget {
  final int captionsCount;
  final int chaptersCount;
  final VoidCallback onCaptionsPressed;
  final VoidCallback onChaptersPressed;
  final BuildContext context;

  const VideoCaptionsChaptersSection({
    required this.captionsCount,
    required this.chaptersCount,
    required this.onCaptionsPressed,
    required this.onChaptersPressed,
    required this.context,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onCaptionsPressed,
            icon: Stack(
              alignment: AlignmentGeometry.center,
              children: [
                const SizedBox(width: 42, height: 42),
                SvgPicture.asset(
                  'assets/icons/closed_caption_outlined.svg',
                  width: 36,
                ),
                if (captionsCount > 0)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
              ],
            ),
            label: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t(context)!.captions),
                Text(
                  captionsCount > 0
                      ? t(context)!.captionsCount(captionsCount)
                      : t(context)!.noCaptionAdded,
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onChaptersPressed,
            icon: Stack(
              alignment: AlignmentGeometry.center,
              children: [
                const SizedBox(width: 42, height: 42),
                const Icon(LucideIcons.bookOpen, size: 36),
                if (chaptersCount > 0)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
              ],
            ),
            label: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t(context)!.chapters),
                Text(
                  chaptersCount > 0
                      ? t(context)!.chaptersCount(chaptersCount)
                      : t(context)!.noChaptersAdded,
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
