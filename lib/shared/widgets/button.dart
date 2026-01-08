import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;

  const CustomElevatedButton({super.key, this.onPressed, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.95,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(60)),
        child: child,
      ),
    );
  }
}

class UnderlinedTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final TextStyle textStyle;
  final Alignment alignment;

  const UnderlinedTextButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.textStyle,
    this.alignment = Alignment.topLeft,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Align(
      alignment: alignment,
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.only(bottom: 1.0),
          alignment: alignment,
          minimumSize: const Size(48.0, 48.0),
          side: BorderSide.none,
        ),
        onPressed: onPressed,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 1.0, color: colorScheme.onPrimary),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 1.0),
            child: Text(text, style: textStyle),
          ),
        ),
      ),
    );
  }
}
