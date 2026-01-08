import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/shared.dart';

class CustomAlertDialog extends StatelessWidget {
  final Widget? icon;
  final String title;
  final String textContent;
  final String? secondContent;
  final Widget? content;
  final String? cancelText;
  final String? confirmText;
  final Future<void> Function()? onConfirm;
  final bool? showAgain;
  final ValueChanged<bool?>? onShowAgain;
  final bool? shouldPopOnConfirm;

  const CustomAlertDialog({
    super.key,
    this.icon,
    required this.title,
    required this.textContent,
    this.secondContent,
    this.content,
    this.onConfirm,
    this.cancelText,
    this.confirmText,
    this.showAgain,
    this.onShowAgain,
    this.shouldPopOnConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final initialShowAgain = showAgain;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      contentPadding: EdgeInsets.zero,
      titlePadding: const EdgeInsets.only(top: 8.0, right: 8.0),
      insetPadding: const EdgeInsets.all(20),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Spacer(),
          IconButton(
            icon: Icon(
              LucideIcons.x,
              semanticLabel: cancelText ?? t(context)!.cancel,
            ),
            onPressed: () {
              Navigator.of(context).pop(false);
            },
          ),
        ],
      ),
      content: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null) ...[icon!, const SizedBox(height: 8)],
              Text(
                title,
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Text(
                textContent,
                style: textTheme.displayLarge,
                textAlign: TextAlign.center,
              ),
              if (secondContent != null) ...{
                const SizedBox(height: 24),
                Text(
                  secondContent!,
                  style: textTheme.displayLarge,
                  textAlign: TextAlign.center,
                ),
              },
              if (content != null) ...[const SizedBox(height: 8), content!],
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      actions: [
        if (showAgain != null && onShowAgain != null)
          CustomCheckboxListTile(
            value: showAgain!,
            onChanged: onShowAgain!,
            title: t(context)!.showMeThisAgain,
          ),
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: Semantics(
            label: confirmText,
            child: CustomElevatedButton(
              onPressed: onConfirm != null
                  ? () {
                      onConfirm!().then((_) {
                        if (context.mounted &&
                            (shouldPopOnConfirm ?? true) &&
                            Navigator.canPop(context)) {
                          Navigator.of(context).pop(true);
                        }
                      });
                    }
                  : null,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  confirmText ?? t(context)!.confirm,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),
        Semantics(
          label: cancelText,
          child: UnderlinedTextButton(
            onPressed: () {
              if (showAgain != null && onShowAgain != null) {
                onShowAgain!(initialShowAgain);
              }
              Navigator.of(context).pop(false);
            },
            text: cancelText ?? t(context)!.cancel,
            textStyle: textTheme.displayLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
            alignment: Alignment.center,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class CustomDialog extends StatelessWidget {
  final Widget content;
  final double? height;

  const CustomDialog({super.key, required this.content, this.height});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.all(20),
      child: Stack(
        children: <Widget>[
          Container(
            width: double.infinity,
            height: height,
            padding: const EdgeInsets.all(20.0),
            child: content,
          ),
          Positioned(
            top: 5,
            right: 5,
            child: IconButton(
              icon: Icon(
                LucideIcons.x,
                size: 32,
                semanticLabel: t(context)!.cancel,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TitleContentDialog extends StatelessWidget {
  final String title;
  final String content;
  final String? secondContent;

  const TitleContentDialog({
    super.key,
    required this.title,
    required this.content,
    this.secondContent,
  });

  @override
  Widget build(BuildContext context) {
    return CustomDialog(
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 10),
            Text(content),
            if (secondContent != null) ...{
              const SizedBox(height: 10),
              Text(secondContent!),
            },
          ],
        ),
      ),
    );
  }
}
