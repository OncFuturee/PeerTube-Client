import 'package:flutter/material.dart';

class CustomPopupMenuButton<T> extends StatelessWidget {
  final List<PopupMenuEntry<T>> Function(BuildContext) itemBuilder;
  final void Function(T)? onSelected;
  final Widget? icon;
  final double? iconSize;
  final Color? iconColor;
  final EdgeInsetsGeometry padding;

  const CustomPopupMenuButton({
    super.key,
    required this.itemBuilder,
    this.onSelected,
    this.icon,
    this.iconSize,
    this.iconColor,
    this.padding = const EdgeInsets.all(8.0),
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      popUpAnimationStyle: AnimationStyle.noAnimation,
      offset: const Offset(-10, 42),
      iconSize: iconSize,
      iconColor: iconColor,
      onSelected: onSelected,
      icon: icon ?? const Icon(Icons.more_vert),
      itemBuilder: itemBuilder,
      padding: padding,
    );
  }
}
