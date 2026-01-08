import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/shared.dart';

class ProfileSettingsScreen extends ConsumerWidget {
  const ProfileSettingsScreen({super.key});

  Future<void> _handleUpload(
    BuildContext context,
    WidgetRef ref,
    File avatarFile,
  ) async {
    try {
      final userService = ref.read(userServiceProvider);
      await userService.updateAvatar(avatarFile);
      ref.invalidate(myUserProvider);
      final user = await ref.read(myUserProvider.future);
      final avatarPath = getImagePathForSize(user!.account.avatars, 60);
      final account = await ref.read(currentConnectedAccountProvider.future);
      await ref
          .read(connectedAccountServiceProvider)
          .updateAvatarUrl(
            account.id!,
            avatarPath == null
                ? null
                : buildUri(user.account.host, avatarPath).toString(),
          );
      ref.invalidate(currentConnectedAccountProvider);

      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: t(context)!.avatarUploadedSuccessfully,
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
          message: t(context)!.failedToUploadAvatar(e.toString()),
          isSuccess: false,
        );
      }
    }
  }

  Future<void> _handleDelete(BuildContext context, WidgetRef ref) async {
    try {
      final userService = ref.read(userServiceProvider);
      await userService.deleteAvatar();
      ref.invalidate(myUserProvider);
      final account = await ref.read(currentConnectedAccountProvider.future);
      await ref
          .read(connectedAccountServiceProvider)
          .updateAvatarUrl(account.id!, null);
      ref.invalidate(currentConnectedAccountProvider);

      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: t(context)!.avatarDeleted,
          isSuccess: true,
        );
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackbar.show(
          context,
          message: t(context)!.error(e.toString()),
          isSuccess: false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayNameController = TextEditingController();
    final descriptionController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.profileSettings)),
      body: AsyncValueWidget(
        value: ref.watch(myUserProvider),
        dataBuilder: (user) {
          if (user == null) {
            return Center(child: Text(t(context)!.noUserFound));
          }

          displayNameController.text = user.account.displayName;
          descriptionController.text = user.account.description ?? '';

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            AvatarBuilder(
                              host: user.account.host,
                              name: user.account.displayName,
                              size: 140,
                              borderRadius: 70,
                              actorImageList: user.account.avatars,
                            ),
                            Positioned(
                              bottom: 10,
                              right: 0,
                              child: ImageUploadButton(
                                onUpload: (image) =>
                                    _handleUpload(context, ref, image),
                                onDelete: () => _handleDelete(context, ref),
                                hasImage: user.account.avatars.isNotEmpty,
                                changeImageDescription: t(
                                  context,
                                )!.updateAvatar,
                                uploadImageDescription: t(
                                  context,
                                )!.uploadANewAvatar,
                                deleteImageDescription: t(
                                  context,
                                )!.removeAvatar,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.account.displayName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              user.username,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: TextEditingController(text: user.username),
                    labelText: t(context)!.username,
                    isRequired: true,
                    enabled: false,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t(context)!.peopleCanFindYouUsingUsername(
                      user.username,
                      user.account.host,
                    ),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  CustomTextFormField(
                    controller: displayNameController,
                    labelText: t(context)!.displayName,
                    isRequired: true,
                    hintText: t(context)!.enterYourDisplayName,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: descriptionController,
                    labelText: t(context)!.description,
                    maxLines: 4,
                    hintText: t(context)!.enterADescriptionAboutYourself,
                  ),
                  const Spacer(),
                  CustomElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        try {
                          ref
                              .read(userServiceProvider)
                              .updateProfile(
                                displayNameController.text,
                                descriptionController.text,
                              );
                          ref.invalidate(myUserProvider);
                          final account = await ref.read(
                            currentConnectedAccountProvider.future,
                          );
                          await ref
                              .read(connectedAccountServiceProvider)
                              .updateDisplayName(
                                account.id!,
                                displayNameController.text,
                              );
                          ref.invalidate(currentConnectedAccountProvider);
                          if (context.mounted) Navigator.of(context).pop();
                        } catch (e) {
                          if (context.mounted) {
                            CustomSnackbar.show(
                              context,
                              message: e.toString(),
                              isSuccess: false,
                            );
                          }
                        }
                      }
                    },
                    child: Text(t(context)!.saveProfile),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
