import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/shared/shared.dart';

class ImageUploadButton extends StatefulWidget {
  final Future<void> Function(File image) onUpload;
  final Future<void> Function() onDelete;
  final bool hasImage;
  final String deleteImageDescription;
  final String uploadImageDescription;
  final String changeImageDescription;
  final double ratioX;
  final double ratioY;

  const ImageUploadButton({
    required this.onUpload,
    required this.onDelete,
    required this.hasImage,
    required this.deleteImageDescription,
    required this.uploadImageDescription,
    required this.changeImageDescription,
    this.ratioX = 1,
    this.ratioY = 1,
    super.key,
  });

  @override
  State<ImageUploadButton> createState() => _ImageUploadButtonState();
}

class _ImageUploadButtonState extends State<ImageUploadButton> {
  bool _isLoading = false;

  Future<void> _cropAndUpload(File image) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: image.path,
      aspectRatio: CropAspectRatio(
        ratioX: widget.ratioX,
        ratioY: widget.ratioY,
      ),
      uiSettings: [
        if (Platform.isAndroid)
          AndroidUiSettings(
            toolbarColor: Theme.of(context).colorScheme.primary,
            toolbarWidgetColor: Theme.of(context).colorScheme.onPrimary,
          ),
        if (Platform.isIOS) IOSUiSettings(aspectRatioLockEnabled: true),
      ],
    );

    if (cropped == null) return;
    await _handleUpload(File(cropped.path));
  }

  Future<void> _handleUpload(File image) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onUpload(image);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _handleDelete() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onDelete();
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _handlePress() async {
    if (!widget.hasImage) {
      CustomImagePicker.show(context, onUpload: _cropAndUpload);
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(LucideIcons.uploadCloud),
              title: Text(widget.changeImageDescription),
              onTap: () {
                Navigator.pop(ctx);
                CustomImagePicker.show(context, onUpload: _cropAndUpload);
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.trash),
              title: Text(widget.deleteImageDescription),
              onTap: () async {
                Navigator.pop(ctx);
                await _handleDelete();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _isLoading ? null : _handlePress,
      child: _isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(
              !widget.hasImage ? LucideIcons.uploadCloud : LucideIcons.pencil,
              semanticLabel: widget.changeImageDescription,
            ),
    );
  }
}

class CustomImagePicker {
  static final ImagePicker _imagePicker = ImagePicker();

  static Future<void> show(
    BuildContext context, {
    required Future<void> Function(File image) onUpload,
  }) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(LucideIcons.image),
            title: Text(t(context)!.chooseFromGallery),
            onTap: () async {
              Navigator.of(context).pop();
              try {
                final image = await _imagePicker.pickImage(
                  source: ImageSource.gallery,
                );
                if (image != null) {
                  await onUpload(File(image.path));
                }
              } catch (e) {
                if (context.mounted) {
                  CustomSnackbar.show(
                    context,
                    message: t(context)!.failedToPickImage(e.toString()),
                    isSuccess: false,
                  );
                }
              }
            },
          ),
          ListTile(
            leading: const Icon(LucideIcons.aperture),
            title: Text(t(context)!.takeAPhoto),
            onTap: () async {
              Navigator.of(context).pop();
              try {
                final XFile? image = await _imagePicker.pickImage(
                  source: ImageSource.camera,
                );
                if (image != null) {
                  await onUpload(File(image.path));
                }
              } catch (e) {
                if (context.mounted) {
                  CustomSnackbar.show(
                    context,
                    message: t(context)!.failedToCaptureImage(e.toString()),
                    isSuccess: false,
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
