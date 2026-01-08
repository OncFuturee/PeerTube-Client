import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/chapters/chapters.dart';
import 'package:peertube/shared/shared.dart';

class UpdateChaptersScreen extends StatefulWidget {
  final String uuid;
  final int videoDuration;
  final List<Chapter> chapters;
  final Function(List<Chapter>) onSave;

  const UpdateChaptersScreen({
    required this.uuid,
    required this.videoDuration,
    required this.chapters,
    required this.onSave,
    super.key,
  });

  @override
  State<UpdateChaptersScreen> createState() => _UpdateChaptersScreenState();
}

class _UpdateChaptersScreenState extends State<UpdateChaptersScreen> {
  bool isSaving = false;
  late List<Chapter> chapters;

  @override
  void initState() {
    super.initState();
    chapters = List.from(widget.chapters);
  }

  Future<void> _showChapterDialog({BuildContext? context, int? index}) async {
    final dialogContext = context ?? this.context;

    final isEditing = index != null;
    final chapter = isEditing ? chapters[index] : null;

    final formKey = GlobalKey<FormState>();
    final timecodeController = TextEditingController(
      text: isEditing ? _formatTimecode(chapter!.timecode) : '',
    );
    final titleController = TextEditingController(
      text: isEditing ? chapter!.title : '',
    );

    await showDialog(
      context: dialogContext,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return CustomAlertDialog(
            title: isEditing
                ? t(context)!.editChapter
                : t(context)!.addAChapter,
            textContent: '',
            shouldPopOnConfirm: false,
            onConfirm: () async {
              if (!formKey.currentState!.validate()) return;

              final timecode = _parseTimecode(timecodeController.text)!;

              final newChapter = Chapter(
                timecode: timecode,
                title: titleController.text.trim(),
              );

              setState(() {
                if (isEditing) {
                  chapters[index] = newChapter;
                } else {
                  chapters.add(newChapter);
                }

                chapters.sort((a, b) => a.timecode.compareTo(b.timecode));
              });

              Navigator.pop(context);
            },
            confirmText: isEditing ? t(context)!.update : t(context)!.add,
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextFormField(
                    controller: timecodeController,
                    labelText: t(context)!.timecodeMmSsOrHhMmSs,
                    isRequired: true,
                    validator: (value) => _validateTimecode(
                      value,
                      chapters,
                      excludeChapter: chapter,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: titleController,
                    labelText: t(context)!.title,
                    isRequired: true,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String? _validateTimecode(
    String? value,
    List<Chapter> chapters, {
    Chapter? excludeChapter,
  }) {
    final parsed = _parseTimecode(value!);
    if (parsed == null) return 'Invalid format';

    if (parsed > widget.videoDuration) {
      return t(context)!.timecodeExceedsVideoDuration;
    }

    final duplicate = chapters.any(
      (c) => c.timecode == parsed && c != excludeChapter,
    );

    if (duplicate) return t(context)!.thisTimecodeAlreadyExists;

    return null;
  }

  int? _parseTimecode(String input) {
    final parts = input.split(':');

    try {
      if (parts.length == 2) {
        final minutes = int.parse(parts[0]);
        final seconds = int.parse(parts[1]);
        if (seconds >= 60) return null;
        return minutes * 60 + seconds;
      } else if (parts.length == 3) {
        final hours = int.parse(parts[0]);
        final minutes = int.parse(parts[1]);
        final seconds = int.parse(parts[2]);
        if (minutes >= 60 || seconds >= 60) return null;
        return hours * 3600 + minutes * 60 + seconds;
      }
    } catch (_) {
      return null;
    }

    return null;
  }

  String _formatTimecode(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;

    if (h > 0) {
      return '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.chapters),
        actions: [
          IconButton(
            onPressed: () => _showChapterDialog(context: context),
            icon: const Icon(LucideIcons.plusCircle),
            tooltip: t(context)!.addAChapter,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: chapters.isEmpty
                ? Center(
                    child: Text(
                      t(context)!.noChaptersAdded,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: chapters.length,
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      final chapter = chapters[index];
                      return Card(
                        key: ValueKey('${chapter.timecode}_$index'),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          title: Text(chapter.title),
                          subtitle: Text(_formatTimecode(chapter.timecode)),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(LucideIcons.pencil),
                                onPressed: () =>
                                    _showChapterDialog(index: index),
                              ),
                              IconButton(
                                icon: const Icon(LucideIcons.trash),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => CustomAlertDialog(
                                      title: t(context)!.confirmation,
                                      textContent: t(context)!
                                          .chapterDeletionDescription(
                                            chapter.title,
                                          ),
                                      onConfirm: () async {
                                        setState(() {
                                          chapters.removeAt(index);
                                        });
                                      },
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
                await widget.onSave(chapters);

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
    );
  }
}
