import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/shared/shared.dart';

class ManageChannelScreen extends ConsumerStatefulWidget {
  final String channelHandle;
  const ManageChannelScreen({required this.channelHandle, super.key});

  @override
  ConsumerState<ManageChannelScreen> createState() =>
      _ManageChannelScreenState();
}

class _ManageChannelScreenState extends ConsumerState<ManageChannelScreen> {
  // Nullable state variables
  String? host;
  String? displayName;
  String? description;
  String? supportText;
  String? owner;
  List<ActorImage>? avatars;
  List<ActorImage>? banners;
  List<String> editors = [];

  bool _isInitialized = false;

  // Getters with fallback values
  String get _host => host ?? '';
  String get _displayName => displayName ?? 'Channel name';
  String get _description => description ?? '';
  String get _supportText => supportText ?? '';
  String? get _owner => owner;
  List<ActorImage> get _avatars => avatars ?? [];
  List<ActorImage> get _banners => banners ?? [];

  void _initializeFromChannel(VideoChannelDetails channelDetails) {
    if (_isInitialized) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        host = channelDetails.host;
        displayName = channelDetails.displayName;
        description = channelDetails.description;
        supportText = channelDetails.support;
        owner = channelDetails.ownerAccount?.name;
        avatars = channelDetails.avatars;
        banners = channelDetails.banners;

        _isInitialized = true;
      });
    });
  }

  void _editText({
    required String title,
    required String currentValue,
    required ValueChanged<String> onSave,
    int maxLines = 1,
  }) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: t(context)!.editTitle(title),
        textContent: '',
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: maxLines,
          decoration: InputDecoration(hintText: title),
        ),
        onConfirm: () async {
          final value = controller.text.trim();
          onSave(value);
        },
        confirmText: t(context)!.save,
      ),
    );
  }

  Future<void> _handleImageUpload({
    required BuildContext context,
    required File file,
    required bool isAvatar,
  }) async {
    try {
      final files = isAvatar
          ? await ref
                .read(videoChannelDatasourceProvider)
                .updateVideoChannelAvatar(
                  channelHandle: widget.channelHandle,
                  avatarFile: file,
                )
          : await ref
                .read(videoChannelDatasourceProvider)
                .updateVideoChannelBanner(
                  channelHandle: widget.channelHandle,
                  bannerFile: file,
                );

      setState(() {
        if (isAvatar) {
          avatars = files;
        } else {
          banners = files;
        }
      });

      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: isAvatar
              ? t(context)!.avatarUploadedSuccessfully
              : t(context)!.bannerUploadedSuccessfully,
          isSuccess: true,
        );
      }
    } on FileTooLargeException {
      final config = await ref.watch(currentConfigServerProvider.future);
      final maxSize = config!.avatar.file.size.max;
      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: t(context)!.fileIsTooLarge(maxSize / 1024),
          isSuccess: false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: isAvatar
              ? t(context)!.failedToUploadAvatar(e.toString())
              : t(context)!.failedToUploadBanner(e.toString()),
          isSuccess: false,
        );
      }
    }
  }

  Future<void> _handleImageDeletion({required bool isAvatar}) async {
    try {
      if (isAvatar) {
        await ref
            .read(videoChannelDatasourceProvider)
            .deleteVideoChannelAvatar(channelHandle: widget.channelHandle);
        setState(() => avatars = []);
      } else {
        await ref
            .read(videoChannelDatasourceProvider)
            .deleteVideoChannelBanner(channelHandle: widget.channelHandle);
        setState(() => banners = []);
      }

      if (mounted) {
        CustomSnackbar.show(
          isSuccess: true,
          context,
          message: t(context)!.imageDeletedSuccessfully,
        );
      }
    } catch (_) {
      if (mounted) {
        CustomSnackbar.show(
          context,
          message: t(context)!.imageDeletionFailed,
          isSuccess: false,
        );
      }
    }
  }

  Widget _buildBanner() {
    return Stack(
      children: [
        _banners.isEmpty
            ? Container(
                height: MediaQuery.of(context).size.width / 6,
                width: double.infinity,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Center(
                  child: Text(
                    t(context)!.noBannerSet,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              )
            : SizedBox(
                height: MediaQuery.of(context).size.width / 6,
                width: double.infinity,
                child: CustomCachedNetworkImage(
                  semanticLabel: t(context)!.videoChannelBanner,
                  imageUrl: buildUri(
                    _host,
                    getImagePathForSize(
                      _banners,
                      MediaQuery.of(context).size.width,
                    )!,
                  ).toString(),
                ),
              ),
        Positioned(
          right: 6,
          bottom: 6,
          child: ImageUploadButton(
            onUpload: (file) => _handleImageUpload(
              context: context,
              file: file,
              isAvatar: false,
            ),
            onDelete: () => _handleImageDeletion(isAvatar: false),
            changeImageDescription: t(context)!.updateBanner,
            uploadImageDescription: t(context)!.uplaodANewBanner,
            deleteImageDescription: t(context)!.removeBanner,
            hasImage: _banners.isNotEmpty,
            ratioX: 6,
            ratioY: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    return SizedBox(
      height: 120,
      width: 120,
      child: Stack(
        children: [
          AvatarBuilder(
            host: _host,
            name: _displayName,
            size: 96,
            actorImageList: _avatars,
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: ImageUploadButton(
              onUpload: (file) => _handleImageUpload(
                context: context,
                file: file,
                isAvatar: true,
              ),
              onDelete: () => _handleImageDeletion(isAvatar: true),
              changeImageDescription: t(context)!.updateAvatar,
              uploadImageDescription: t(context)!.uploadANewAvatar,
              deleteImageDescription: t(context)!.removeAvatar,
              hasImage: _avatars.isNotEmpty,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildBanner(), const SizedBox(height: 16), _buildAvatar()],
    );
  }

  Widget _buildListTile({
    required String title,
    required String value,
    VoidCallback? onEdit,
    int maxLines = 1,
  }) {
    return ListTile(
      title: Text(title),
      subtitle: Text(
        value.isEmpty ? t(context)!.notSet : value,
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: value.isEmpty
              ? Theme.of(context).colorScheme.onTertiary
              : null,
          fontStyle: value.isEmpty ? FontStyle.italic : null,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(LucideIcons.pencil),
        onPressed: onEdit,
      ),
      onTap: onEdit,
    );
  }

  Widget _buildEditorPermissionsDialog() {
    return CustomDialog(
      content: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t(context)!.editorsCan),
            SizedBox(height: 8),
            Text(t(context)!.publishVideosInThisChannel),
            Text(
              t(
                context,
              )!.manageUpdateOrDeleteVideosCommentsPlaylistsOfThisChannel,
            ),
            Text(t(context)!.addOrDeleteChannelSynchronization),
            Text(
              t(context)!.updateInformationOfThisChannelTitleDescriptionBanner,
            ),
            SizedBox(height: 12),
            Text(t(context)!.butEditorsCannot),
            SizedBox(height: 8),
            Text(t(context)!.deleteTheChannelEditor),
            Text(t(context)!.addOrRemoveOtherEditors),
          ],
        ),
      ),
    );
  }

  Widget _buildCollaborators() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          title: Text(
            t(context)!.editors,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        ListTile(title: Text(t(context)!.owner), subtitle: Text(_owner!)),
        AsyncValueWidget(
          value: ref.watch(currentConfigServerProvider),
          loadingWidget: SizedBox.shrink(),
          dataBuilder: (config) {
            if (config == null ||
                compareVersions(config.serverVersion, '8.0.0') < 0) {
              return SizedBox.shrink();
            }
            return ListTile(
              title: Row(
                children: [
                  Text(t(context)!.currentEditors),
                  IconButton(
                    onPressed: () => showDialog(
                      context: context,
                      builder: (context) => _buildEditorPermissionsDialog(),
                    ),
                    icon: Icon(
                      LucideIcons.helpCircle,
                      semanticLabel: t(context)!.showInformation,
                    ),
                  ),
                ],
              ),
              trailing: IconButton(
                onPressed: () => GoRouter.of(context).push(
                  '/creator/video-channels/manage/collaborators/${widget.channelHandle}',
                ),
                icon: Icon(LucideIcons.pencil),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInformationSection(VideoChannelDetails channelDetails) {
    return Column(
      children: [
        ListTile(
          title: Text(
            t(context)!.informations,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        _buildListTile(
          title: t(context)!.name,
          value: _displayName,
          onEdit: () => _editText(
            title: t(context)!.name,
            currentValue: _displayName,
            onSave: (v) {
              ref
                  .read(videoChannelServiceProvider)
                  .updateDisplayName(channel: channelDetails, displayName: v);
              setState(() => displayName = v.isEmpty ? null : v);
            },
          ),
        ),
        _buildListTile(
          title: t(context)!.description,
          value: _description,
          maxLines: 3,
          onEdit: () => _editText(
            title: t(context)!.description,
            currentValue: _description,
            onSave: (v) {
              ref
                  .read(videoChannelServiceProvider)
                  .updateDescription(
                    channel: channelDetails,
                    description: v.isEmpty ? null : v,
                  );
              setState(() => description = v.isEmpty ? null : v);
            },
            maxLines: 4,
          ),
        ),
        _buildListTile(
          title: t(context)!.support,
          value: _supportText,
          onEdit: () => _editText(
            title: t(context)!.support,
            currentValue: _supportText,
            onSave: (v) {
              ref
                  .read(videoChannelServiceProvider)
                  .updateSupport(
                    channel: channelDetails,
                    support: v.isEmpty ? null : v,
                  );
              setState(() => supportText = v.isEmpty ? null : v);
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;

        ref.invalidate(videoChannelDetailsProvider(widget.channelHandle));
        ref.invalidate(accountDatasourceProvider);

        Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(t(context)!.manageChannel)),
        body: AsyncValueWidget(
          value: ref.watch(videoChannelDetailsProvider(widget.channelHandle)),
          dataBuilder: (channelDetails) {
            _initializeFromChannel(channelDetails);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImageColumn(),
                  const SizedBox(height: 16),
                  const Divider(),
                  _buildInformationSection(channelDetails),
                  const Divider(),
                  if (_owner != null) _buildCollaborators(),
                  const SizedBox(height: 32),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
