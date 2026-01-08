import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/routes/settings/settings_screen.dart';
import 'package:peertube/shared/shared.dart';

class AdvancedSettingsScreen extends ConsumerWidget {
  final bool isDarkTheme = false;

  const AdvancedSettingsScreen({super.key});

  @override
  Widget build(context, ref) {
    var textTheme = Theme.of(context).textTheme;
    var colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.advancedSettings)),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Indexes',
              style: textTheme.displayMedium!.copyWith(
                color: colorScheme.onSecondaryContainer,
              ),
            ),
          ),
          buildSettingItem(
            context,
            icon: LucideIcons.search,
            title: t(context)!.searchIndex,
            subtitle: t(
              context,
            )!.searchIndexUsedToDisplayVideosInTheExploreSectionOfTheLocalAccount,
            onTap: () => _showSearchIndexDialog(context, ref),
          ),
          buildSettingItem(
            context,
            icon: LucideIcons.server,
            title: t(context)!.platformIndex,
            subtitle: t(context)!.indexUsedToDisplayTheListOfPeertubePlatforms,
            onTap: () => _showPlatformIndexDialog(context, ref),
          ),
        ],
      ),
    );
  }

  void _showIndexDialog({
    required BuildContext context,
    required WidgetRef ref,
    required String title,
    required String initialValue,
    required VoidCallback onReset,
    required ValueChanged<String> onSet,
  }) {
    final textController = TextEditingController(text: initialValue);

    showDialog(
      context: context,
      builder: (context) {
        return CustomDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 10),
              CustomTextFormField(controller: textController, labelText: title),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      onReset();
                      Navigator.of(context).pop();
                    },
                    child: Text('Reset'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      onSet(textController.text);
                      Navigator.of(context).pop();
                    },
                    child: Text('Set'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSearchIndexDialog(BuildContext context, WidgetRef ref) {
    _showIndexDialog(
      context: context,
      ref: ref,
      title: t(context)!.searchIndexHost,
      initialValue: ref.read(sharedUtilityProvider).searchIndexHost,
      onReset: () => ref.read(sharedUtilityProvider).removeSearchIndexHost(),
      onSet: (newValue) =>
          ref.read(sharedUtilityProvider).setSearchIndexHost(newValue),
    );
  }

  void _showPlatformIndexDialog(BuildContext context, WidgetRef ref) {
    _showIndexDialog(
      context: context,
      ref: ref,
      title: t(context)!.platformIndexHost,
      initialValue: ref.read(sharedUtilityProvider).platformIndexHost,
      onReset: () => ref.read(sharedUtilityProvider).removePlatformIndexHost(),
      onSet: (newValue) =>
          ref.read(sharedUtilityProvider).setPlatformIndexHost(newValue),
    );
  }
}
