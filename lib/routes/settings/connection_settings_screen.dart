import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/shared.dart';
import 'package:url_launcher/url_launcher.dart';

class ConnectionSettingsScreen extends ConsumerWidget {
  const ConnectionSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final passwordFormKey = GlobalKey<FormState>();

    final newEmailController = TextEditingController();
    final currentPasswordEmailController = TextEditingController();
    final emailFormKey = GlobalKey<FormState>();

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.connectionSettings)),
      body: SingleChildScrollView(
        child: AsyncValueWidget(
          value: ref.watch(myUserProvider),
          dataBuilder: (user) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Form(
                    key: passwordFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t(context)!.changePassword,
                          style: textTheme.displayMedium!.copyWith(
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: currentPasswordController,
                          labelText: t(context)!.currentPassword,
                          isRequired: true,
                          obscureText: true,
                          maxLines: 1,
                          hintText: t(context)!.enterYourCurrentPassword,
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: newPasswordController,
                          labelText: t(context)!.newPassword,
                          isRequired: true,
                          obscureText: true,
                          maxLines: 1,
                          hintText: t(context)!.enterYourNewPassword,
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: confirmPasswordController,
                          labelText: t(context)!.confirmNewPassword,
                          isRequired: true,
                          obscureText: true,
                          maxLines: 1,
                          hintText: t(context)!.reEnterYourNewPassword,
                          validator: (value) {
                            if (value != newPasswordController.text) {
                              return t(context)!.newPasswordsDoNotCorrespond;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            if (passwordFormKey.currentState!.validate()) {
                              try {
                                ref
                                    .read(userServiceProvider)
                                    .updatePassword(
                                      currentPasswordController.text,
                                      newPasswordController.text,
                                    );
                                currentPasswordController.clear();
                                newPasswordController.clear();
                                CustomSnackbar.show(
                                  context,
                                  message: t(
                                    context,
                                  )!.passwordUpdatedSuccessfully,
                                  isSuccess: true,
                                );
                              } catch (e) {
                                CustomSnackbar.show(
                                  context,
                                  message: e.toString(),
                                  isSuccess: false,
                                );
                              }
                            }
                          },
                          child: Text(t(context)!.changePassword),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Form(
                    key: emailFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (user!.pendingEmail != null)
                          Text(
                            t(context)!.emailIsAwaitingEmailVerification(
                              user.pendingEmail!,
                            ),
                            style: textTheme.bodyMedium!.copyWith(
                              color: colorScheme.error,
                            ),
                          ),
                        const SizedBox(height: 8),
                        Text(
                          t(context)!.changeEmail,
                          style: textTheme.displayMedium!.copyWith(
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          t(context)!.yourCurrentEmailIs(user.email),
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: newEmailController,
                          labelText: t(context)!.newEmail,
                          isRequired: true,
                          maxLines: 1,
                          hintText: t(context)!.enterYourNewEmail,
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: currentPasswordEmailController,
                          labelText: t(context)!.currentPassword,
                          isRequired: true,
                          obscureText: true,
                          maxLines: 1,
                          hintText: t(context)!.enterYourCurrentPassword,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () async {
                            if (emailFormKey.currentState!.validate()) {
                              try {
                                await ref
                                    .read(userServiceProvider)
                                    .updateEmail(
                                      email: newEmailController.text,
                                      currentPassword:
                                          currentPasswordEmailController.text,
                                    );
                                newEmailController.clear();
                                currentPasswordEmailController.clear();
                                ref.invalidate(myUserProvider);
                                if (context.mounted) {
                                  CustomSnackbar.show(
                                    context,
                                    message: t(
                                      context,
                                    )!.emailUpdatedSuccessfully,
                                    isSuccess: true,
                                  );
                                }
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
                          child: Text(t(context)!.changeEmail),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    t(context)!.twoFactorAuthentication,
                    style: textTheme.displayMedium!.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t(context)!.twoFactorAuthenticationDescription,
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final uri = buildUri(
                        user.account.host,
                        '/my-account/settings',
                      );
                      launchUrl(uri, mode: LaunchMode.externalApplication);
                    },
                    child: Text(t(context)!.manageTwoFactorAuthentication),
                  ),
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
