import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

enum _CaptionChangeType { none, create, delete, update }

class UpdateCaptionScreen extends ConsumerStatefulWidget {
  final String uuid;
  final Map<String, String?> captions;
  final Function(Map<String, String?>) onSave;

  const UpdateCaptionScreen({
    required this.uuid,
    required this.captions,
    required this.onSave,
    super.key,
  });

  @override
  ConsumerState createState() => _UpdateCaptionScreenState();
}

class _UpdateCaptionScreenState extends ConsumerState<UpdateCaptionScreen> {
  bool _isLoading = true;
  bool isSaving = false;

  Map<String, _CaptionChangeType> _captionStates = {};

  Map<String, dynamic>? _translations;
  late Map<String, String> _languages;
  late List<String> _authorizedExtensions;
  late int _maxSize;

  late Map<String, String?> _captions;

  @override
  void initState() {
    super.initState();
    _captions = Map.from(widget.captions);
    _captionStates = {
      for (final entry in widget.captions.entries)
        entry.key: entry.value == null
            ? _CaptionChangeType.none
            : _CaptionChangeType.none,
    };

    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final config = await ref.read(currentConfigServerProvider.future);

    _authorizedExtensions = config!.videoCaption.file.extensions;
    _maxSize = config.videoCaption.file.size.max;

    _translations = await ref.read(
      serverTranslationsProvider(
        locale: ref.read(myLocaleProvider).toString(),
      ).future,
    );

    _languages = await ref.read(videoDatasourceProvider).fetchVideoLanguages();

    setState(() {
      _isLoading = false;
    });
  }

  List<MapEntry<String, String>> _getSortedOptions() {
    final entries = _languages.entries.toList();
    entries.sort((a, b) {
      final translatedA = _translations?[a.value] ?? a.value;
      final translatedB = _translations?[b.value] ?? b.value;
      return translatedA.toLowerCase().compareTo(translatedB.toLowerCase());
    });
    return entries;
  }

  Future<void> _addCaption(String locale, File file) async {
    setState(() {
      final hadExisting = widget.captions[locale] != null;

      _captions[locale] = file.path;
      _captionStates[locale] = hadExisting
          ? _CaptionChangeType.update
          : _CaptionChangeType.create;
    });
  }

  void _removeCaption(String locale) {
    setState(() {
      if (widget.captions[locale] != null) {
        _captionStates[locale] = _CaptionChangeType.delete;
        _captions[locale] = null;
      } else {
        _captionStates[locale] = _CaptionChangeType.none;
        _captions.remove(locale);
      }
    });
  }

  void _cancelChange(String locale) {
    setState(() {
      final original = widget.captions[locale];

      _captions[locale] = original;

      _captionStates[locale] = _CaptionChangeType.none;

      if (original == null) {
        _captions.remove(locale);
      }
    });
  }

  Future<void> _showAddCaptionDialog(BuildContext context) async {
    String? selectedLanguage;
    File? selectedFile;
    String? selectedFileName;
    File? existingFile;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final isReplacing =
              selectedLanguage != null &&
              _captions.containsKey(selectedLanguage);

          if (isReplacing && existingFile == null) {
            final path = _captions[selectedLanguage];
            if (path != null) existingFile = File(path);
          }

          return CustomAlertDialog(
            title: t(context)!.addACaption,
            textContent: '',
            onConfirm: selectedLanguage != null && selectedFile != null
                ? () async {
                    _addCaption(selectedLanguage!, selectedFile!);
                    Navigator.pop(context);
                  }
                : null,
            confirmText: isReplacing ? t(context)!.replace : t(context)!.add,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  isDense: true,
                  menuMaxHeight: MediaQuery.of(context).size.height * 0.5,
                  decoration: InputDecoration(
                    labelText: t(context)!.language,
                    border: OutlineInputBorder(),
                  ),
                  initialValue: selectedLanguage,
                  items: _getSortedOptions()
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(_translations?[e.value] ?? e.value),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setDialogState(() {
                      selectedLanguage = value;
                      selectedFile = null;
                      selectedFileName = null;
                      existingFile = null;

                      if (value != null && _captions.containsKey(value)) {
                        final path = _captions[value];
                        if (path != null) existingFile = File(path);
                      }
                    });
                  },
                ),

                const SizedBox(height: 16),

                if (isReplacing && existingFile != null)
                  _CurrentFileWarning(existingFile!),

                TextButton.icon(
                  onPressed: () async {
                    final result = await FilePicker.platform.pickFiles(
                      allowMultiple: false,
                      type: FileType.custom,
                      allowedExtensions: _authorizedExtensions
                          .map((e) => e.replaceFirst('.', '').toLowerCase())
                          .toList(),
                    );

                    if (result == null) return;

                    final picked = result.files.first;
                    final path = picked.path;
                    if (path == null) return;

                    final ext = picked.name.split('.').last.toLowerCase();

                    if (!_authorizedExtensions
                        .map((e) => e.replaceFirst('.', '').toLowerCase())
                        .contains(ext)) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${t(context)!.thisFileTypeIsNotAllowed}\n'
                            '${t(context)!.allowedExtensions(_authorizedExtensions.join(', '))}',
                          ),
                        ),
                      );
                      return;
                    }

                    final file = File(path);

                    final fileLength = await file.length();

                    if (fileLength > _maxSize) {
                      if (context.mounted) {
                        CustomSnackbar.show(
                          context,
                          isSuccess: false,
                          message:
                              '${t(context)!.fileTooLarge(humanFileSize(fileLength))} '
                              '${t(context)!.maximumAllowedSize(humanFileSize(_maxSize))}',
                        );
                      }
                      return;
                    }

                    setDialogState(() {
                      selectedFile = file;
                      selectedFileName = picked.name;
                    });
                  },
                  icon: const Icon(LucideIcons.fileUp),
                  label: Text(selectedFileName ?? t(context)!.chooseAFile),
                ),

                const SizedBox(height: 8),
                Text(
                  '${t(context)!.allowedExtensions(_authorizedExtensions.join(", "))}\n'
                  '${t(context)!.maximumAllowedSize(humanFileSize(_maxSize))}',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(t(context)!.captions)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.captions),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.plusCircle),
            onPressed: () => _showAddCaptionDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _captions.isEmpty
                  ? Center(
                      child: Text(
                        t(context)!.noCaptionAdded,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _captions.length,
                      itemBuilder: (context, index) {
                        final entry = _captions.entries.elementAt(index);
                        final locale = entry.key;
                        final path = entry.value;
                        final state =
                            _captionStates[locale] ?? _CaptionChangeType.none;

                        if (path == null &&
                            state != _CaptionChangeType.delete) {
                          return const SizedBox.shrink();
                        }

                        final languageName =
                            _translations?[_languages[locale]] ??
                            _languages[locale] ??
                            locale;

                        String? statusText;
                        Color? statusColor;

                        switch (state) {
                          case _CaptionChangeType.create:
                            statusText = t(context)!.willBeCreatedOnSave;
                            statusColor = Colors.green;
                            break;
                          case _CaptionChangeType.delete:
                            statusText = t(context)!.willBeDeletedOnSave;
                            statusColor = Colors.red;
                            break;
                          case _CaptionChangeType.update:
                            statusText = t(context)!.willBeUpdatedOnSave;
                            statusColor = Colors.orange;
                            break;
                          default:
                            statusText = null;
                        }

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: SvgPicture.asset(
                              'assets/icons/closed_caption_outlined.svg',
                              width: 36,
                              colorFilter: ColorFilter.mode(
                                Theme.of(context).colorScheme.onPrimary,
                                BlendMode.srcIn,
                              ),
                            ),
                            title: Text(languageName),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (path != null)
                                  Text(
                                    path.split('/').last,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                if (statusText != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        color: statusColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (state != _CaptionChangeType.none)
                                  IconButton(
                                    tooltip: t(context)!.cancel,
                                    icon: const Icon(LucideIcons.undo2),
                                    onPressed: () => _cancelChange(locale),
                                  ),

                                if (state != _CaptionChangeType.delete)
                                  IconButton(
                                    icon: const Icon(LucideIcons.trash),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => CustomAlertDialog(
                                          title: t(context)!.confirmation,
                                          textContent: t(
                                            context,
                                          )!.confirmDeleteCaption(languageName),
                                          onConfirm: () async =>
                                              _removeCaption(locale),
                                        ),
                                      );
                                    },
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () async {
                  setState(() => isSaving = true);
                  final changes = <String, String?>{
                    for (final entry in _captionStates.entries)
                      if (entry.value != _CaptionChangeType.none)
                        entry.key: _captions[entry.key],
                  };

                  await widget.onSave(changes);

                  if (context.mounted) Navigator.pop(context);
                },
                icon: isSaving ? null : const Icon(LucideIcons.checkCircle),
                label: isSaving
                    ? const CircularProgressIndicator()
                    : Text(t(context)!.save),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrentFileWarning extends StatelessWidget {
  final File file;

  const _CurrentFileWarning(this.file);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            LucideIcons.alertTriangle,
            color: Theme.of(context).colorScheme.primary,
            size: 48,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t(context)!.currentFile,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  file.path.split('/').last,
                  style: const TextStyle(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
