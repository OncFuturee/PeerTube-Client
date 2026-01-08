import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/creator/update_captions_screen.dart';
import 'package:peertube/routes/creator/update_chapters_screen.dart';
import 'package:peertube/shared/shared.dart';

class UpdateVideoScreen extends ConsumerStatefulWidget {
  final String videoUuid;

  const UpdateVideoScreen({required this.videoUuid, super.key});

  @override
  ConsumerState createState() => _UpdateVideoScreenState();
}

class _UpdateVideoScreenState extends ConsumerState<UpdateVideoScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _videoPasswordController =
      TextEditingController();

  File? _thumbnailFile;
  int? _channelId;

  Map<String, dynamic>? _translations;
  Map<String, String>? _privacies;
  Map<String, String>? _categories;
  Map<String, String>? _licences;
  Map<String, String>? _languages;
  List<String>? _tags;

  int? _selectedLicence;
  int? _selectedPrivacy;
  int? _selectedCategory;
  String? _selectedLanguage;

  Map<String, String?>? _captions;
  List<Chapter>? _chapters;

  bool _isLoading = true;
  bool _isSaving = false;
  VideoDetails? _videoDetails;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      _videoDetails = await ref
          .read(videoDatasourceProvider)
          .fetchVideo(widget.videoUuid);
      _channelId = _videoDetails?.channel.id;
      _titleController.text = _videoDetails?.name ?? '';
      _descriptionController.text = _videoDetails?.description ?? '';

      final captionsList = await ref
          .read(videoCaptionsDatasourceProvider)
          .fetchCaptions(widget.videoUuid);
      _captions = {for (final c in captionsList) c.language.id: c.fileUrl};

      _chapters = await ref
          .read(videoDatasourceProvider)
          .fetchChapters(widget.videoUuid);

      _translations = await ref.read(
        serverTranslationsProvider(
          locale: ref.watch(myLocaleProvider).toString(),
        ).future,
      );
      _privacies = await ref
          .read(videoDatasourceProvider)
          .fetchVideoPrivacies();
      _categories = await ref
          .read(videoDatasourceProvider)
          .fetchVideoCategories();
      _licences = await ref.read(videoDatasourceProvider).fetchVideoLicences();
      _languages = await ref
          .read(videoDatasourceProvider)
          .fetchVideoLanguages();

      setState(() {
        _selectedLicence = _videoDetails?.licence.id;
        _selectedPrivacy = _videoDetails?.privacy.id?.index;
        _selectedCategory = _videoDetails?.category.id;
        _selectedLanguage = _videoDetails?.language.id;
        _tags = _videoDetails?.tags ?? [];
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
    _videoPasswordController.dispose();
    super.dispose();
  }

  void _onSubtitlesPressed() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UpdateCaptionScreen(
          uuid: widget.videoUuid,
          captions: _captions ?? {},
          onSave: (changes) async {
            if (changes.isEmpty) return;
            final newCaptions = Map<String, String?>.from(_captions ?? {});

            for (final entry in changes.entries) {
              final languageCode = entry.key;
              final captionPath = entry.value;

              if (captionPath != null) {
                final captionFile = File(captionPath);
                if (!await captionFile.exists()) {
                  throw Exception('File not found: $captionPath');
                }

                await ref
                    .read(videoManageDatasourceProvider)
                    .updateVideoCaption(
                      videoUuid: widget.videoUuid,
                      languageCode: languageCode,
                      captionFile: captionFile,
                    );

                newCaptions[languageCode] = captionPath;
              } else {
                await ref
                    .read(videoManageDatasourceProvider)
                    .deleteVideoCaption(
                      videoUuid: widget.videoUuid,
                      languageCode: languageCode,
                    );

                newCaptions.remove(languageCode);
              }
            }

            setState(() => _captions = newCaptions);
          },
        ),
      ),
    );
  }

  void _onChaptersPressed() async {
    final duration = _videoDetails?.duration ?? 0;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UpdateChaptersScreen(
          uuid: widget.videoUuid,
          videoDuration: duration,
          chapters: _chapters ?? [],
          onSave: (chapters) async {
            await ref
                .read(videoManageDatasourceProvider)
                .updateChapters(
                  videoUuid: widget.videoUuid,
                  chapters: chapters,
                );
            if (mounted) {
              setState(() {
                _chapters = chapters;
              });
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(t(context)!.updateVideo)),
        body: const SafeArea(child: Center(child: CircularProgressIndicator())),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.updateVideo)),
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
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
                                      style: TextStyle(
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: ImageUploadButton(
                              onUpload: (file) async {
                                ref
                                    .read(videoManageDatasourceProvider)
                                    .updateVideoThumbnail(
                                      videoUuid: widget.videoUuid,
                                      thumbnailFile: file,
                                    );
                              },
                              onDelete: () async {
                                ref
                                    .read(videoManageDatasourceProvider)
                                    .updateVideoThumbnail(
                                      videoUuid: widget.videoUuid,
                                      thumbnailFile: null,
                                    );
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

                      VideoMetadataForm(
                        translations: _translations,
                        privacies: _privacies,
                        categories: _categories,
                        licences: _licences,
                        languages: _languages,
                        tags: _tags,
                        selectedLicence: _selectedLicence,
                        selectedPrivacy: _selectedPrivacy,
                        selectedCategory: _selectedCategory,
                        selectedLanguage: _selectedLanguage,
                        videoPasswordController: _videoPasswordController,
                        onTagsChanged: (tags) => setState(() => _tags = tags),
                        onLicenceChanged: (licence) =>
                            setState(() => _selectedLicence = licence),
                        onPrivacyChanged: (privacy) =>
                            setState(() => _selectedPrivacy = privacy),
                        onCategoryChanged: (category) =>
                            setState(() => _selectedCategory = category),
                        onLanguageChanged: (language) =>
                            setState(() => _selectedLanguage = language),
                        onDeleteConfirm: () async {
                          await ref
                              .read(videoManageDatasourceProvider)
                              .deleteVideo(widget.videoUuid);
                          if (context.mounted) {
                            CustomSnackbar.show(
                              context,
                              message: t(context)!.videoDeletedSuccessfully,
                              isSuccess: true,
                            );
                            GoRouter.of(context).go('/creator');
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Theme.of(context).colorScheme.surfaceContainerLowest,
                ],
                stops: const [0.0, 1.0],
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: CustomElevatedButton(
              onPressed: _isSaving ? null : _saveVideo,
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
                  : Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Icon(LucideIcons.checkCircle, size: 48),
                        ),
                        Text(t(context)!.save),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveVideo() async {
    setState(() => _isSaving = true);
    try {
      if (_formKey.currentState!.validate()) {
        List<String>? videoPasswords;
        if (_selectedPrivacy != null &&
            _privacies![_selectedPrivacy.toString()] == 'Password protected') {
          videoPasswords = [_videoPasswordController.text];
        }
        await ref
            .read(videoManageServiceProvider)
            .updateVideoFromVideo(
              videoUuid: widget.videoUuid,
              videoUpdateParams: VideoUpdateParams(
                name: _titleController.text,
                description: Optional(
                  _descriptionController.text.isEmpty
                      ? null
                      : _descriptionController.text,
                ),
                language: Optional(_selectedLanguage),
                licence: Optional(_selectedLicence),
                privacy: _selectedPrivacy,
                tags: _tags,
                category: Optional(_selectedCategory),
                videoPasswords: videoPasswords,
                channelId: _channelId,
              ),
              chapters: Optional(_chapters),
            );
        if (mounted) {
          GoRouter.of(context).pop();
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
