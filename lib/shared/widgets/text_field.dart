import 'package:flutter/material.dart';

import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/shared/utils/translate.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final int? maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final bool searchTheme;
  final bool obscureText;
  final bool isRequired;
  final String? Function(String?)? validator;
  final bool? enabled;
  final Iterable<String>? autofillHints;
  final Widget? suffixIcon;

  const CustomTextFormField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.maxLines,
    this.maxLength,
    this.keyboardType,
    this.validator,
    this.searchTheme = false,
    this.obscureText = false,
    this.isRequired = false,
    this.enabled,
    this.autofillHints,
    this.suffixIcon,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _textVisible;

  @override
  void initState() {
    _textVisible = widget.obscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    EdgeInsetsGeometry contentPadding = const EdgeInsets.symmetric(
      horizontal: 16.0,
    );
    if (widget.maxLines != null && widget.maxLines! > 1) {
      contentPadding = const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 12.0,
      );
    }
    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      obscureText: _textVisible,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      autofillHints: widget.autofillHints,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      validator: (value) {
        if (widget.isRequired && (value == null || value.isEmpty)) {
          return t(context)!.fieldRequired;
        }
        if (widget.validator != null) {
          return widget.validator!(value);
        }
        return null;
      },
      keyboardType: widget.keyboardType,
      style: TextStyle(
        color: widget.enabled == false
            ? colorScheme.onSecondary
            : widget.searchTheme
            ? colorScheme.onSecondary
            : colorScheme.onSurfaceVariant,
      ),
      cursorColor: colorScheme.onSurfaceVariant,
      decoration: InputDecoration(
        prefixIcon: widget.searchTheme
            ? const Icon(LucideIcons.search, size: 16)
            : null,
        labelText: widget.labelText,
        helperText: widget.helperText,
        hintText: widget.hintText,
        errorText: widget.errorText,
        labelStyle: Theme.of(context).textTheme.displayLarge!.copyWith(
          color: widget.enabled == false
              ? colorScheme.onSecondary
              : colorScheme.onSurfaceVariant,
          fontWeight: widget.searchTheme ? FontWeight.normal : FontWeight.bold,
        ),
        hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        errorMaxLines: 3,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colorScheme.primary, width: 2.0),
          borderRadius: BorderRadius.circular(4.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colorScheme.error, width: 1.0),
          borderRadius: BorderRadius.circular(4.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colorScheme.error, width: 2.0),
          borderRadius: BorderRadius.circular(4.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.searchTheme
                ? Colors.transparent
                : colorScheme.onSecondary,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(4.0),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(4.0),
        ),
        contentPadding: contentPadding,
        fillColor: widget.searchTheme
            ? colorScheme.surfaceContainerHigh
            : Colors.transparent,
        filled: true,
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(
                  _textVisible ? LucideIcons.eye : LucideIcons.eyeOff,
                  semanticLabel: _textVisible
                      ? t(context)!.hidePassword
                      : t(context)!.showPassword,
                ),
                onPressed: () => setState(() => _textVisible = !_textVisible),
              )
            : widget.suffixIcon,
      ),
    );
  }
}
