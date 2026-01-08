// lib/shared/widgets/video_form_widgets.dart
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/shared.dart';

class VideoSelectionTile extends StatelessWidget {
  final String title;
  final Map<String, String> options;
  final String? currentValue;
  final String emptyText;
  final Function(String?) onSelect;
  final bool isNullable;
  final Map<String, dynamic>? translations;

  const VideoSelectionTile({
    required this.title,
    required this.options,
    required this.currentValue,
    required this.emptyText,
    required this.onSelect,
    this.isNullable = false,
    this.translations,
    super.key,
  });

  String _getTranslatedValue(String? key) {
    if (key == null) return '';
    final value = options[key];
    if (value == null) return '';
    return translations?[value] ?? value;
  }

  List<MapEntry<String, String>> _getSortedOptions() {
    final entries = options.entries.toList();
    entries.sort((a, b) {
      final translatedA = translations?[a.value] ?? a.value;
      final translatedB = translations?[b.value] ?? b.value;
      return translatedA.toLowerCase().compareTo(translatedB.toLowerCase());
    });
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final subtitle = currentValue != null
        ? _getTranslatedValue(currentValue)
        : null;

    return ListTile(
      title: Text(title),
      subtitle: subtitle != null && subtitle.isNotEmpty
          ? Text(subtitle)
          : Text(
              emptyText,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
      trailing: const Icon(LucideIcons.pencil),
      onTap: () => _showSelectionBottomSheet(context),
    );
  }

  void _showSelectionBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            Navigator.pop(context);
          },
          child: DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.3,
            maxChildSize: 0.9,
            expand: false,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        children: [
                          if (isNullable) ...[
                            ListTile(
                              selected: currentValue == null,
                              selectedTileColor: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.1),
                              title: Text(
                                emptyText,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimary,
                                ),
                              ),
                              trailing: currentValue == null
                                  ? const Icon(Icons.check)
                                  : null,
                              onTap: () {
                                onSelect(null);
                                Navigator.of(context).pop();
                              },
                            ),
                            const Divider(),
                          ],
                          ..._getSortedOptions().map((entry) {
                            final translated =
                                translations?[entry.value] ?? entry.value;
                            final isSelected = currentValue == entry.key;
                            return ListTile(
                              selected: isSelected,
                              selectedTileColor: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.1),
                              title: Text(
                                translated,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimary,
                                ),
                              ),
                              trailing: isSelected
                                  ? const Icon(Icons.check)
                                  : null,
                              onTap: () {
                                if (isNullable && isSelected) {
                                  onSelect(null);
                                } else {
                                  onSelect(entry.key);
                                }
                                Navigator.of(context).pop();
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class VideoTagsTile extends StatelessWidget {
  final List<String>? tags;
  final Function(List<String>) onTagsChanged;

  const VideoTagsTile({
    required this.tags,
    required this.onTagsChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String subtitle;

    if (tags == null || tags!.isEmpty) {
      subtitle = t(context)!.noTags;
    } else if (tags!.length < 4) {
      subtitle = tags!.join(', ');
    } else {
      final displayedTags = tags!.take(3).join(', ');
      final remaining = tags!.length - 3;
      subtitle =
          '$displayedTags (+$remaining autre${remaining > 1 ? 's' : ''})';
    }

    return ListTile(
      title: Text(t(context)!.tags),
      subtitle: Text(
        subtitle,
        style: tags == null || tags!.isEmpty
            ? const TextStyle(fontStyle: FontStyle.italic)
            : null,
      ),
      trailing: const Icon(LucideIcons.pencil),
      onTap: () => _showTagsDialog(context),
    );
  }

  void _showTagsDialog(BuildContext context) {
    final TextEditingController tagController = TextEditingController();
    final List<String> tempTags = List.from(tags ?? []);

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final formKey = GlobalKey<FormState>();
            return CustomAlertDialog(
              title: t(context)!.manageTags,
              textContent: '',
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Form(
                      key: formKey,
                      child: CustomTextFormField(
                        controller: tagController,
                        labelText: t(context)!.manageTags,
                        hintText: t(context)!.twoTo30Characters,
                        errorText: tempTags.length >= 5
                            ? t(context)!.maximumOf5TagsReached
                            : null,
                        validator: (value) {
                          if (value == null ||
                              value.length < 2 ||
                              value.length > 30) {
                            return t(
                              context,
                            )!.tagMustBeBetween2And30CharactersLong;
                          }
                          if (tempTags.contains(value.trim())) {
                            return t(context)!.thisTagHasAlreadyBeenAdded;
                          }
                          if (tempTags.length >= 5) {
                            return t(context)!.maximumOf5TagsReached;
                          }
                          return null;
                        },
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: tempTags.length >= 5
                              ? null
                              : () {
                                  final tag = tagController.text.trim();
                                  if (formKey.currentState!.validate()) {
                                    if (!tempTags.contains(tag)) {
                                      setDialogState(() {
                                        tempTags.add(tag);
                                        tagController.clear();
                                      });
                                    }
                                  }
                                },
                        ),
                        maxLength: 30,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (tempTags.isNotEmpty) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          t(context)!.addedTags(tempTags.length),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...tempTags.asMap().entries.map((entry) {
                        final index = entry.key;
                        final tag = entry.value;
                        return ListTile(
                          dense: true,
                          title: Text(tag),
                          trailing: IconButton(
                            icon: const Icon(Icons.close, size: 20),
                            onPressed: () {
                              setDialogState(() {
                                tempTags.removeAt(index);
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ],
                ),
              ),
              onConfirm: tempTags.isNotEmpty
                  ? () async {
                      onTagsChanged(tempTags);
                    }
                  : null,
            );
          },
        );
      },
    );
  }
}

class VideoPasswordField extends StatelessWidget {
  final TextEditingController controller;

  const VideoPasswordField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: controller,
      labelText: t(context)!.videoPassword,
      hintText: t(context)!.enterAPasswordToProtectYourVideo,
      obscureText: true,
      maxLines: 1,
      isRequired: true,
      validator: (value) {
        if (value != null && (value.length < 2)) {
          return t(context)!.thePasswordMustContainAtLeast2Characters;
        }
        return null;
      },
    );
  }
}

class VideoTitleDescriptionFields extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;

  const VideoTitleDescriptionFields({
    required this.titleController,
    required this.descriptionController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextFormField(
          controller: titleController,
          maxLength: 120,
          labelText: t(context)!.title,
          hintText: t(context)!.enterTheVideoTitle,
          isRequired: true,
          validator: (value) {
            if (value != null && (value.length < 3 || value.length > 120)) {
              return t(context)!.theTitleMustBeBetween3And120CharactersLong;
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        CustomTextFormField(
          controller: descriptionController,
          labelText: t(context)!.description,
          hintText: t(context)!.enterADescription,
          maxLines: 6,
        ),
      ],
    );
  }
}

class VideoMetadataForm extends StatelessWidget {
  final Map<String, dynamic>? translations;
  final Map<String, String>? privacies;
  final Map<String, String>? categories;
  final Map<String, String>? licences;
  final Map<String, String>? languages;
  final List<String>? tags;
  final int? selectedLicence;
  final int? selectedPrivacy;
  final int? selectedCategory;
  final String? selectedLanguage;
  final TextEditingController? videoPasswordController;
  final Function(List<String>) onTagsChanged;
  final Function(int?) onLicenceChanged;
  final Function(int) onPrivacyChanged;
  final Function(int?) onCategoryChanged;
  final Function(String?) onLanguageChanged;
  final Future<void> Function() onDeleteConfirm;

  const VideoMetadataForm({
    required this.translations,
    required this.privacies,
    required this.categories,
    required this.licences,
    required this.languages,
    required this.tags,
    required this.selectedLicence,
    required this.selectedPrivacy,
    required this.selectedCategory,
    required this.selectedLanguage,
    required this.onTagsChanged,
    required this.onLicenceChanged,
    required this.onPrivacyChanged,
    required this.onCategoryChanged,
    required this.onLanguageChanged,
    this.videoPasswordController,
    required this.onDeleteConfirm,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        VideoTagsTile(tags: tags, onTagsChanged: onTagsChanged),
        VideoSelectionTile(
          title: t(context)!.licence,
          options: licences!,
          currentValue: selectedLicence?.toString(),
          emptyText: t(context)!.noLicence,
          isNullable: true,
          translations: translations,
          onSelect: (key) =>
              onLicenceChanged(key != null ? int.parse(key) : null),
        ),
        VideoSelectionTile(
          title: t(context)!.privacy,
          options: privacies!,
          currentValue: selectedPrivacy?.toString(),
          emptyText: t(context)!.noPrivacy,
          isNullable: false,
          translations: translations,
          onSelect: (key) => onPrivacyChanged(int.parse(key!)),
        ),
        if (selectedPrivacy != null &&
            privacies![selectedPrivacy.toString()] == 'Password protected' &&
            videoPasswordController != null) ...[
          const SizedBox(height: 16),
          VideoPasswordField(controller: videoPasswordController!),
        ],
        VideoSelectionTile(
          title: t(context)!.category,
          options: categories!,
          currentValue: selectedCategory?.toString(),
          emptyText: t(context)!.noCategory,
          isNullable: true,
          translations: translations,
          onSelect: (key) =>
              onCategoryChanged(key != null ? int.parse(key) : null),
        ),
        VideoSelectionTile(
          title: t(context)!.languageWord,
          options: languages!,
          currentValue: selectedLanguage,
          emptyText: t(context)!.noLanguage,
          isNullable: true,
          translations: translations,
          onSelect: onLanguageChanged,
        ),
        Divider(),
        ListTile(
          title: Text(
            t(context)!.deleteTheVideo,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          trailing: Icon(
            LucideIcons.chevronRight,
            color: Theme.of(context).colorScheme.error,
          ),
          onTap: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (context) => CustomAlertDialog(
                title: t(context)!.confirmation,
                textContent: t(context)!.deleteVideoConfirmation,
                onConfirm: () async {},
              ),
            );
            if (confirm == true) {
              onDeleteConfirm;
            }
          },
        ),
      ],
    );
  }
}
