import 'package:flutter/material.dart';

import 'package:visibility_detector/visibility_detector.dart';

class NotificationBubble extends StatelessWidget {
  const NotificationBubble({
    super.key,
    required this.offstage,
    this.borderColor,
    this.onVisibilityChanged,
  });

  final bool offstage;
  final Color? borderColor;
  final void Function(bool visible)? onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    Widget bubble = Offstage(
      offstage: offstage,
      child: Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xffa87ede),
          border: Border.all(
            color: borderColor ?? Theme.of(context).colorScheme.surface,
            width: 1,
          ),
        ),
      ),
    );

    if (onVisibilityChanged != null) {
      return VisibilityDetector(
        key: key ?? const Key('notification_bubble'),
        onVisibilityChanged: (info) {
          onVisibilityChanged!(info.visibleFraction == 1);
        },
        child: bubble,
      );
    }

    return bubble;
  }
}
