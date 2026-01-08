import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/creator/update_captions_screen.dart';
import 'package:peertube/routes/creator/update_chapters_screen.dart';
import 'package:peertube/shared/shared.dart';
import 'package:video_player/video_player.dart';

class PublishScreen extends ConsumerStatefulWidget {
  final String uploadId;

  const PublishScreen({required this.uploadId, super.key});

  @override
  ConsumerState createState() => _PublishScreenState();
}

class _PublishScreenState extends ConsumerState<PublishScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  File? _thumbnailFile;
  int? _channelId;

  Map<String, String?>? _captions;
  List<Chapter>? _chapters;

  bool _isLoading = true;
  bool _isSaving = false;
  VideoUpload? _upload;
  int? _accountId;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      _upload = await ref
          .read(videoManageServiceProvider)
          .getVideoUploadByUploadId(widget.uploadId);
      _channelId = _upload?.channelId;
      _thumbnailFile = _upload?.thumbnailFilePath == null
          ? null
          : File(_upload!.thumbnailFilePath!);
      _captions = _upload?.captions;
      _chapters = _upload?.chapters;
      _titleController.text = _upload?.name ?? '';
      _descriptionController.text = _upload?.description ?? '';

      final account = await ref.read(currentConnectedAccountProvider.future);
      setState(() {
        _accountId = account.id!;
        _isLoading = false;
      });
    } catch (e) {
      // Handle error
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onSubtitlesPressed() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UpdateCaptionScreen(
          uuid: widget.uploadId,
          captions: _captions ?? {},
          onSave: (changes) async {
            if (changes.isEmpty) return;

            final newCaptions = Map<String, String?>.from(_captions ?? {});

            final dir = await getApplicationDocumentsDirectory();
            final captionsDir = Directory(
              '${dir.path}/uploads/${widget.uploadId}/captions',
            );

            if (!await captionsDir.exists()) {
              await captionsDir.create(recursive: true);
            }

            for (final entry in changes.entries) {
              final locale = entry.key;
              final newCaptionPath = entry.value;

              final oldCaptionPath = _captions?[locale];

              if (newCaptionPath != null) {
                final newFile = File(newCaptionPath);

                if (!await newFile.exists()) {
                  throw Exception('File not found: $newCaptionPath');
                }

                if (oldCaptionPath != null) {
                  final oldFile = File(oldCaptionPath);
                  if (await oldFile.exists()) {
                    await oldFile.delete();
                  }
                }

                final originalName = newCaptionPath.split('/').last;
                final newFileName = '${locale}_$originalName';
                final destPath = '${captionsDir.path}/$newFileName';

                final savedFile = await newFile.copy(destPath);

                newCaptions[locale] = savedFile.path;
              } else {
                if (oldCaptionPath != null) {
                  final oldFile = File(oldCaptionPath);
                  if (await oldFile.exists()) {
                    await oldFile.delete();
                  }
                }

                newCaptions.remove(locale);
              }
            }

            setState(() => _captions = newCaptions);
          },
        ),
      ),
    );
  }

  void _onChaptersPressed() async {
    final file = ref.read(currentVideoFileToUploadProvider);
    final controller = VideoPlayerController.file(File(file!.path));
    await controller.initialize();
    final duration = controller.value.duration.inSeconds;
    controller.dispose();
    if (mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => UpdateChaptersScreen(
            uuid: widget.uploadId,
            videoDuration: duration,
            chapters: _chapters ?? [],
            onSave: (chapters) => setState(() => _chapters = chapters),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(t(context)!.newVideo)),
        body: const SafeArea(child: Center(child: CircularProgressIndicator())),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.newVideo)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSaving ? null : _saveAndContinue,
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: _isSaving
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                )
              : Text(t(context)!.next),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Stack(
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.width * 9 / 16,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        image: _thumbnailFile != null
                            ? DecorationImage(
                                image: FileImage(_thumbnailFile!),
                                fit: BoxFit.cover,
                              )
                            : null,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _thumbnailFile == null
                          ? Center(
                              child: Text(
                                t(context)!.noThumbnailSet,
                                style: TextStyle(fontStyle: FontStyle.italic),
                              ),
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: ImageUploadButton(
                        onUpload: (file) async {
                          setState(() {
                            _thumbnailFile = file;
                          });
                        },
                        onDelete: () async {
                          setState(() {
                            _thumbnailFile = null;
                          });
                        },
                        hasImage: _thumbnailFile != null,
                        deleteImageDescription: t(context)!.deleteImage,
                        uploadImageDescription: t(context)!.uploadImage,
                        changeImageDescription: t(context)!.changeImage,
                        ratioX: 16,
                        ratioY: 9,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                VideoCaptionsChaptersSection(
                  captionsCount: _captions?.length ?? 0,
                  chaptersCount: _chapters?.length ?? 0,
                  onCaptionsPressed: _onSubtitlesPressed,
                  onChaptersPressed: _onChaptersPressed,
                  context: context,
                ),
                const SizedBox(height: 16),
                VideoBasicInfoForm(
                  selectedChannelId: _channelId,
                  onChannelSelected: (channelId) =>
                      setState(() => _channelId = channelId),
                  titleController: _titleController,
                  descriptionController: _descriptionController,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveAndContinue() async {
    setState(() => _isSaving = true);
    try {
      if (_formKey.currentState!.validate()) {
        await ref
            .read(videoManageServiceProvider)
            .updateUpload(
              uploadId: widget.uploadId,
              accountId: _accountId!,
              name: _titleController.text,
              description: Optional(
                _descriptionController.text.isEmpty
                    ? null
                    : _descriptionController.text,
              ),
              channelId: _channelId,
              thumbnailFile: Optional(_thumbnailFile),
              chapters: Optional(_chapters),
              captions: _captions,
            );
        if (mounted) {
          GoRouter.of(
            context,
          ).push('/creator/videos/create/manage/${widget.uploadId}');
        }
      }
    } on Exception catch (e) {
      if (mounted) {
        CustomSnackbar.show(context, message: e.toString(), isSuccess: false);
      }
      rethrow;
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }
}
