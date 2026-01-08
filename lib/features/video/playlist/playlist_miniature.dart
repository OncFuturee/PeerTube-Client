import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:peertube/shared/shared.dart';

class PlaylistMiniature extends ConsumerWidget {
  final String? thumbnailUrl;
  final String? name;
  final int videoCount;
  final VoidCallback? onTap;

  static const double height = 110;
  static const double width = 178;

  const PlaylistMiniature({
    this.thumbnailUrl,
    this.name,
    required this.videoCount,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          height: height,
          width: width,
          child: Stack(
            children: [
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  height: 98,
                  width: 168,
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    border: Border.all(color: colorScheme.secondaryContainer),
                  ),
                ),
              ),
              Center(
                child: Container(
                  height: 98,
                  width: 168,
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    border: Border.all(color: colorScheme.secondaryContainer),
                  ),
                ),
              ),
              Positioned(
                child: SizedBox(
                  height: 98,
                  width: 168,
                  child: Stack(
                    children: [
                      thumbnailUrl == null
                          ? Container(
                              height: 98,
                              width: 168,
                              decoration: BoxDecoration(
                                color: colorScheme.secondary,
                                border: Border.all(
                                  color: colorScheme.secondaryContainer,
                                ),
                              ),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                color: colorScheme.secondary,
                                border: Border.all(
                                  color: colorScheme.secondaryContainer,
                                ),
                              ),
                              child: CustomCachedNetworkImage(
                                imageUrl: thumbnailUrl!,
                                height: 98,
                                width: double.infinity,
                              ),
                            ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 98,
                            color: colorScheme.secondary.withValues(alpha: 0.8),
                            padding: const EdgeInsets.all(8.0),
                            child: RotatedBox(
                              quarterTurns: 3,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (name != null)
                                    Text(
                                      name!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  Text(
                                    t(context)!.totalVideos(
                                      NumberFormat.decimalPattern(
                                        ref
                                            .watch(myLocaleProvider)
                                            .languageCode,
                                      ).format(videoCount),
                                    ),
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
