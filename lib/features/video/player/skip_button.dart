import 'package:flutter/material.dart';

import 'package:peertube/shared/shared.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final double rotationAngle;
  final bool enabled;

  const SkipButton({
    required this.icon,
    required this.rotationAngle,
    this.onPressed,
    this.enabled = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: enabled ? onPressed : null,
      icon: Transform.rotate(
        angle: rotationAngle,
        child: Icon(
          icon,
          size: 18,
          color: enabled ? Colors.white : Colors.grey.withValues(alpha: 0.5),
        ),
      ),
      padding: const EdgeInsets.all(12),
      constraints: const BoxConstraints(),
      splashRadius: 24,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(
          beige300.withValues(alpha: enabled ? 0.14 : 0.05),
        ),
      ),
    );
  }
}
