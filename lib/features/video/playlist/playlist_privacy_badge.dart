import 'package:flutter/material.dart';

import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/shared/shared.dart';

class PrivacyBadge extends StatelessWidget {
  final PlaylistPrivacy privacy;

  const PrivacyBadge({super.key, required this.privacy});

  @override
  Widget build(BuildContext context) {
    final Map<PlaylistPrivacy, String> labels = {
      PlaylistPrivacy.public: t(context)!.public,
      PlaylistPrivacy.unlisted: t(context)!.unlisted,
      PlaylistPrivacy.private: t(context)!.private,
    };

    final Map<PlaylistPrivacy, Color> colors = {
      PlaylistPrivacy.public: Colors.green,
      PlaylistPrivacy.unlisted: Colors.orange,
      PlaylistPrivacy.private: Colors.red,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: colors[privacy]?.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors[privacy]!),
      ),
      child: Text(
        labels[privacy]!,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
