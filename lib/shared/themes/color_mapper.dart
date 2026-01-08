import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:peertube/shared/shared.dart';

class CustomColorMapper implements ColorMapper {
  const CustomColorMapper({required this.baseColor, this.accentColor});

  static const _rawBaseColor = beige300;
  static const _rawAccentColor = orange400;

  final Color baseColor;
  final Color? accentColor;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (color == _rawBaseColor) return baseColor;

    final accentColor = this.accentColor;
    if (accentColor != null && color == _rawAccentColor) return accentColor;

    return color;
  }
}
