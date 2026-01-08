import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class ManageUpload extends ConsumerStatefulWidget {
  final String uploadId;

  const ManageUpload({required this.uploadId, super.key});

  @override
  ConsumerState createState() => _ManageUploadState();
}

class _ManageUploadState extends ConsumerState<ManageUpload> {
  bool _isLoading = true;
  bool _isPublishing = false;
  final _formKey = GlobalKey<FormState>();

  Map<String, dynamic>? _translations;
  Map<String, String>? _privacies;
  Map<String, String>? _categories;
  Map<String, String>? _licences;
  Map<String, String>? _languages;
  List<String>? _tags;

  final TextEditingController _videoPasswordController =
      TextEditingController();

  int? _selectedLicence;
  int? _selectedPrivacy;
  int? _selectedCategory;
  String? _selectedLanguage;

  int? _accountId;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  int? _findPrivateKey() {
    if (_privacies == null || _privacies!.isEmpty) return null;

    final entry = _privacies!.entries.firstWhereOrNull(
      (e) => e.value.toLowerCase() == 'private'.toLowerCase(),
    );

    if (entry == null) return null;

    return int.tryParse(entry.key);
  }

  Future<void> _loadInitialData() async {
    try {
      final upload = await ref
          .read(videoManageServiceProvider)
          .getVideoUploadByUploadId(widget.uploadId);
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
      final account = await ref.read(currentConnectedAccountProvider.future);
      setState(() {
        _selectedLicence = upload.licence;
        _selectedPrivacy = upload.privacy ?? _findPrivateKey();
        _selectedCategory = upload.category;
        _selectedLanguage = upload.language;
        _tags = upload.tags ?? [];
        _accountId = account.id!;
        _isLoading = false;
      });
    } catch (e) {
      // Handle error
    }
  }

  @override
  void dispose() {
    _videoPasswordController.dispose();
    super.dispose();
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
      floatingActionButton: CustomElevatedButton(
        onPressed: _isPublishing ? null : _publishVideo,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: _isPublishing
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
              : Text(t(context)!.publishMyVideo),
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
                  onDeleteConfirm: _deleteVideo,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _publishVideo() async {
    setState(() => _isPublishing = true);
    try {
      if (!_formKey.currentState!.validate()) {
        return;
      }
      List<String>? videoPasswords;
      if (_selectedPrivacy != null &&
          _privacies![_selectedPrivacy.toString()] == 'Password protected') {
        videoPasswords = [_videoPasswordController.text];
      }
      await ref
          .read(videoManageServiceProvider)
          .updateUpload(
            uploadId: widget.uploadId,
            accountId: _accountId!,
            language: Optional(_selectedLanguage),
            licence: Optional(_selectedLicence),
            privacy: _selectedPrivacy,
            tags: _tags,
            category: Optional(_selectedCategory),
            isManageFinished: true,
            videoPasswords: videoPasswords,
          );
      if (mounted) {
        GoRouter.of(context).go('/creator');
      }
    } catch (e) {
      if (mounted) {
        CustomSnackbar.show(context, message: e.toString(), isSuccess: false);
      }
      rethrow;
    } finally {
      if (mounted) {
        setState(() => _isPublishing = false);
      }
    }
  }

  Future<void> _deleteVideo() async {
    await ref
        .read(videoManageServiceProvider)
        .cancelUpload(uploadId: widget.uploadId, accountId: _accountId!);
    if (mounted) {
      CustomSnackbar.show(
        context,
        message: t(context)!.videoDeletedSuccessfully,
        isSuccess: true,
      );
      GoRouter.of(context).go('/creator');
    }
  }
}
