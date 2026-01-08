import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/shared.dart';

class CreateChannelScreen extends ConsumerStatefulWidget {
  const CreateChannelScreen({super.key});

  @override
  ConsumerState<CreateChannelScreen> createState() =>
      _CreateChannelScreenState();
}

class _CreateChannelScreenState extends ConsumerState<CreateChannelScreen> {
  final _formKey = GlobalKey<FormState>();

  int _currentStep = 0;
  bool _isSubmitting = false;

  final _nameController = TextEditingController();
  final _displayNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _supportTextController = TextEditingController();

  File? _avatarFile;
  File? _bannerFile;

  void _nextStep() {
    if (_currentStep < 2) {
      if (_formKey.currentState!.validate()) setState(() => _currentStep++);
    } else {
      _submit();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _currentStep = 1);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(videoChannelDatasourceProvider)
          .createVideoChannel(
            displayName: _displayNameController.text.trim(),
            name: _nameController.text.trim(),
            description: _descriptionController.text.isEmpty
                ? null
                : _descriptionController.text,
            support: _supportTextController.text.isEmpty
                ? null
                : _supportTextController.text,
          );
      ref.invalidate(myUserProvider);
    } on DioException catch (e) {
      if (e.response?.statusCode == HttpStatus.conflict) {
        if (mounted) {
          CustomSnackbar.show(
            context,
            isSuccess: false,
            message: t(
              context,
            )!.channelNameAlreadyExistsOnThisPlatform(_nameController.text),
          );

          setState(() {
            _currentStep = 0;
            _isSubmitting = false;
          });
          return;
        }
      } else {
        if (mounted) {
          CustomSnackbar.show(
            context,
            isSuccess: false,
            message: t(context)!.error(e.toString()),
          );
          setState(() {
            _currentStep = 0;
            _isSubmitting = false;
          });
          return;
        }
      }
    } on Exception catch (e) {
      if (mounted) {
        CustomSnackbar.show(
          context,
          isSuccess: false,
          message: t(context)!.error(e.toString()),
        );
        setState(() {
          _currentStep = 0;
          _isSubmitting = false;
        });
        return;
      }
    }

    if (_avatarFile != null) {
      try {
        await ref
            .read(videoChannelDatasourceProvider)
            .updateVideoChannelAvatar(
              channelHandle: _nameController.text,
              avatarFile: _avatarFile!,
            );
      } on Exception catch (e) {
        if (mounted) {
          CustomSnackbar.show(
            context,
            isSuccess: false,
            message: t(context)!.error(e.toString()),
          );
          setState(() => _isSubmitting = false);
          Navigator.of(context).pop();
          return;
        }
      }
    }

    try {
      if (_bannerFile != null) {
        await ref
            .read(videoChannelDatasourceProvider)
            .updateVideoChannelBanner(
              channelHandle: _nameController.text,
              bannerFile: _bannerFile!,
            );
      }
      if (mounted) {
        CustomSnackbar.show(
          context,
          isSuccess: true,
          message: t(context)!.channelCreatedSuccessfully,
        );
        Navigator.of(context).pop();
      }
    } on Exception catch (e) {
      if (mounted) {
        CustomSnackbar.show(
          context,
          isSuccess: false,
          message: t(context)!.error(e.toString()),
        );
        setState(() => _isSubmitting = false);
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color mainColor = theme.colorScheme.secondaryContainer;
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.createChannel)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Stepper(
            type: StepperType.vertical,
            connectorThickness: 3,
            connectorColor: WidgetStateProperty.all(mainColor),
            stepIconBuilder: (index, state) {
              final bool isActive = index == _currentStep;

              return Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: isActive ? mainColor : Colors.white,
                  border: Border.all(color: mainColor, width: 2),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: isActive ? Colors.white : mainColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
            currentStep: _currentStep,
            onStepContinue: _isSubmitting ? null : _nextStep,
            onStepCancel: _isSubmitting ? null : _prevStep,
            controlsBuilder: (context, details) {
              final isLastStep = details.stepIndex == 2;

              return Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: details.onStepContinue,
                      child: _isSubmitting && isLastStep
                          ? CircularProgressIndicator(strokeWidth: 2)
                          : Text(
                              isLastStep
                                  ? t(context)!.create
                                  : t(context)!.next,
                            ),
                    ),
                    const SizedBox(width: 12),
                    if (details.stepIndex > 0 && !_isSubmitting)
                      TextButton(
                        onPressed: details.onStepCancel,
                        child: Text(t(context)!.back),
                      ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: Text(t(context)!.informations),
                isActive: _currentStep >= 1,
                content: Column(
                  children: [
                    SizedBox(height: 4),
                    AsyncValueWidget(
                      value: ref.watch(myUserProvider),
                      loadingWidget: SizedBox.shrink(),
                      dataBuilder: (user) {
                        return CustomTextFormField(
                          controller: _nameController,
                          labelText: t(context)!.name,
                          hintText: t(context)!.exampleMyChannel,
                          isRequired: true,
                          validator: (value) {
                            final s = value?.trim() ?? '';

                            if (!RegExp(r'^[a-z0-9_.]+$').hasMatch(s)) {
                              return t(context)!.invalidFormatVideoChannelName;
                            }

                            if (user != null &&
                                user.videoChannels.any(
                                  (channel) =>
                                      channel.name.toLowerCase() ==
                                      s.toLowerCase(),
                                )) {
                              return t(
                                context,
                              )!.channelNameAlreadyExistsOnThisPlatform(
                                value ?? '',
                              );
                            }
                            return null;
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormField(
                      controller: _displayNameController,
                      labelText: t(context)!.displayName,
                      isRequired: true,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormField(
                      controller: _descriptionController,
                      labelText: t(context)!.description,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormField(
                      controller: _supportTextController,
                      labelText: t(context)!.support,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              Step(
                title: Text(t(context)!.images),
                isActive: _currentStep >= 0,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t(context)!.banner,
                      style: theme.textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Stack(
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.width * 1 / 6,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            image: _bannerFile != null
                                ? DecorationImage(
                                    image: FileImage(_bannerFile!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: _bannerFile == null
                              ? Center(
                                  child: Text(
                                    t(context)!.noBannerSet,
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
                              setState(() {
                                _bannerFile = file;
                              });
                            },
                            onDelete: () async {
                              setState(() {
                                _bannerFile = null;
                              });
                            },
                            hasImage: _bannerFile != null,
                            deleteImageDescription: t(context)!.removeBanner,
                            uploadImageDescription: t(
                              context,
                            )!.uplaodANewBanner,
                            changeImageDescription: t(context)!.updateBanner,
                            ratioX: 6,
                            ratioY: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Text(
                      t(context)!.avatar,
                      style: theme.textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),

                    SizedBox(
                      width: 120,
                      height: 120,
                      child: Stack(
                        children: [
                          _avatarFile == null
                              ? AvatarBuilder(
                                  host: '',
                                  name: _displayNameController.text,
                                  size: 96,
                                )
                              : Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                      image: FileImage(_avatarFile!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: ImageUploadButton(
                              onUpload: (file) async {
                                setState(() {
                                  _avatarFile = file;
                                });
                              },
                              onDelete: () async {
                                setState(() {
                                  _avatarFile = null;
                                });
                              },
                              hasImage: _avatarFile != null,
                              changeImageDescription: t(context)!.updateAvatar,
                              uploadImageDescription: t(
                                context,
                              )!.uploadANewAvatar,
                              deleteImageDescription: t(context)!.removeAvatar,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Step(
                title: Text(t(context)!.preview),
                isActive: _currentStep >= 2,
                content: AsyncValueWidget(
                  value: ref.watch(currentConnectedAccountProvider),
                  dataBuilder: (account) {
                    final previewChannel = VideoChannelDetails(
                      id: -1,
                      url: '',
                      followingCount: 0,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                      avatars: [],
                      banners: [],
                      name: _nameController.text.trim(),
                      displayName: _displayNameController.text.trim(),
                      description: _descriptionController.text.isEmpty
                          ? null
                          : _descriptionController.text,
                      host: account.host,
                      followersCount: 0,
                      videosCount: 0,
                      isLocal: true,
                      support: _supportTextController.text,
                    );

                    return VideoChannelMiniature(
                      videoChannel: previewChannel,
                      host: account.host,
                      showStatsAndDescription: true,
                      showManageButton: false,
                      avatar: _avatarFile,
                      banner: _bannerFile,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
