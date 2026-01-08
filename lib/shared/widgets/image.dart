import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/logger/logger.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.semanticLabel,
    this.height,
    this.width,
    this.excludeSemantics = false,
  });

  final String imageUrl;
  final String? semanticLabel;
  final double? height;
  final double? width;
  final bool excludeSemantics;

  @override
  Widget build(BuildContext context) {
    return excludeSemantics
        ? ExcludeSemantics(child: _buildImage())
        : Semantics(label: semanticLabel, child: _buildImage());
  }

  Widget _buildImage() {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      height: height,
      width: width,
      errorWidget: (context, url, error) {
        log.error(error.toString());
        return Container(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          child: Center(child: const Icon(LucideIcons.alertCircle)),
        );
      },
    );
  }
}
