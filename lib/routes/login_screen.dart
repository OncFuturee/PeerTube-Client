import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/shared/shared.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _totpController = TextEditingController();

  String? loginError;
  bool showMFAField = false;
  bool _isLoading = false;

  void _showForgotPasswordDialog(BuildContext context) {
    final textController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    showDialog(
      context: context,
      builder: (context) {
        return CustomDialog(
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  t(context)!.forgotYourPassword,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: 8),
                Text(
                  t(context)!.forgotYourPasswordDescription,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: textController,
                  labelText: t(context)!.email,
                  isRequired: true,
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(t(context)!.cancel),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: BorderSide(color: Colors.transparent),
                        ),
                      ),
                      child: Text(t(context)!.reset),
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        try {
                          await ref
                              .read(authServiceProvider)
                              .askResetPassword(
                                email: textController.text,
                                host: ref
                                    .watch(currentPlatformNonNullableProvider)
                                    .host,
                              );
                          if (context.mounted) {
                            CustomSnackbar.show(
                              context,
                              message: t(
                                context,
                              )!.anEmailHasBeenSent(textController.text),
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
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final platform = ref.watch(currentPlatformNonNullableProvider);
    final isKeyboard = MediaQuery.of(context).viewInsets.bottom != 0;

    final forceReconnect = ref.read(forceReconnectProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(platform.name),
        actions: const [AccountAction()],
      ),
      body: Stack(
        children: [
          if (!isKeyboard)
            Positioned(
              top: -580,
              left: -200,
              child: Container(
                width: 800,
                height: 700,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          CustomFutureBuilder(
            future: ref.watch(configServerProvider(host: platform.host).future),
            onData: (config) {
              final plugin = config.plugin.registeredExternalAuths
                  .firstWhereOrNull(
                    (e) => e.npmName == 'peertube-plugin-auth-openid-connect',
                  );

              final redirectOnSingleExternalAuth =
                  config.client.menu.login.redirectOnSingleExternalAuth;

              final useOpenId =
                  plugin != null &&
                  plugin.version.startsWith('0.') == false &&
                  compareVersions(config.serverVersion, '7.3.0') >= 0;

              if (!useOpenId &&
                  forceReconnect != null &&
                  _usernameController.text.isEmpty) {
                _usernameController.text = forceReconnect.username;
              }

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: <Widget>[
                      Offstage(
                        offstage: isKeyboard,
                        child: Center(
                          child: Image.asset(
                            'assets/sepia/happy.png',
                            width: 200,
                            semanticLabel: t(context)!.sepiaPeertubeMascot,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          t(context)!.login,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      Center(
                        child: Text(
                          t(context)!.toInstanceName(platform.name),
                          style: Theme.of(context).textTheme.titleSmall!
                              .copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSecondary,
                              ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      if (forceReconnect != null) ...[
                        Container(
                          padding: const EdgeInsets.all(8.0),
                          margin: const EdgeInsets.only(bottom: 16.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                              color: colorScheme.error,
                              width: 2.0,
                            ),
                          ),
                          child: Text(
                            t(
                              context,
                            )!.youHaveBeenDisconnectedFromYourAccountPleaseLogInAgain,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      if ((!redirectOnSingleExternalAuth && useOpenId) ||
                          !useOpenId) ...[
                        if (!showMFAField) ...[
                          AutofillGroup(
                            child: Column(
                              children: [
                                CustomTextFormField(
                                  controller: _usernameController,
                                  labelText: t(context)!.username,
                                  helperText: t(context)!.helperTextLogin,
                                  keyboardType: TextInputType.emailAddress,
                                  autofillHints: const [AutofillHints.username],
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return t(
                                        context,
                                      )!.pleaseEnterYourUsername;
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 16.0),
                                CustomTextFormField(
                                  controller: _passwordController,
                                  labelText: t(context)!.password,
                                  obscureText: true,
                                  maxLines: 1,
                                  autofillHints: const [AutofillHints.password],
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return t(
                                        context,
                                      )!.pleaseEnterYourPassword;
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          UnderlinedTextButton(
                            onPressed: () => _showForgotPasswordDialog(context),
                            text: t(context)!.forgotMyPassword,
                            textStyle: textTheme.displayLarge!.copyWith(
                              color: colorScheme.onSecondary,
                            ),
                            alignment: Alignment.center,
                          ),
                        ] else ...[
                          CustomTextFormField(
                            controller: _totpController,
                            keyboardType: TextInputType.number,
                            labelText: t(context)!.mfaToken,
                            hintText: t(context)!.mfaTokenDescription,
                            isRequired: true,
                          ),
                          if (loginError == null) SizedBox(height: 16),
                        ],
                      ],
                      if (loginError != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Center(
                            child: Text(
                              loginError!,
                              style: TextStyle(color: colorScheme.error),
                            ),
                          ),
                        ),
                      _isLoading
                          ? Center(
                              child: const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                ),
                              ),
                            )
                          : CustomElevatedButton(
                              onPressed: () async {
                                if (_formKey.currentState != null &&
                                    _formKey.currentState!.validate()) {
                                  setState(() {
                                    _isLoading = true;
                                    loginError = null;
                                  });
                                  try {
                                    if (useOpenId &&
                                        redirectOnSingleExternalAuth) {
                                      final url = Uri.https(
                                        platform.host,
                                        '/plugins/auth-openid-connect/${plugin.version}/auth/openid-connect',
                                        {
                                          'externalRedirectUri':
                                              'peertube://joinpeertube.org/openid-loading',
                                        },
                                      );
                                      launchUrl(
                                        url,
                                        mode: LaunchMode.externalApplication,
                                      );
                                    } else {
                                      final host = platform.host;
                                      final config = await ref.read(
                                        configServerProvider(host: host).future,
                                      );
                                      await ref
                                          .read(authServiceProvider)
                                          .login(
                                            username: _usernameController.text,
                                            password: _passwordController.text,
                                            otpToken: _totpController.text == ''
                                                ? null
                                                : _totpController.text,
                                            host: host,
                                            config: config,
                                            forceReconnect:
                                                forceReconnect != null,
                                          );
                                      ref
                                          .read(forceReconnectProvider.notifier)
                                          .update((state) => null);
                                      if (context.mounted) {
                                        GoRouter.of(context).go('/');
                                      }
                                    }
                                  } on MFAException {
                                    if (context.mounted) {
                                      setState(() {
                                        showMFAField = true;
                                      });
                                    }
                                  } on AuthException {
                                    if (context.mounted) {
                                      setState(() {
                                        loginError = t(
                                          context,
                                        )!.incorrectUsernameOrPassword;
                                      });
                                    }
                                  } on InvalidTwoFactorException {
                                    if (context.mounted) {
                                      setState(() {
                                        loginError = t(
                                          context,
                                        )!.theVerificationCodeIsNotValid;
                                      });
                                    }
                                  } on AccountAlreadyExistsException {
                                    if (context.mounted) {
                                      setState(() {
                                        loginError = t(
                                          context,
                                        )!.accountAlreadyLoggedIn;
                                      });
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      setState(() {
                                        loginError = e.toString();
                                      });
                                    }
                                  } finally {
                                    if (context.mounted) {
                                      setState(() {
                                        _isLoading = false;
                                      });
                                    }
                                  }
                                }
                              },
                              child: Text(t(context)!.login),
                            ),
                      if (useOpenId && !redirectOnSingleExternalAuth)
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                                bottom: 8,
                              ),
                              child: Text(
                                t(context)!.orSignInWith,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                final url = Uri.https(
                                  platform.host,
                                  '/plugins/auth-openid-connect/${plugin.version}/auth/openid-connect',
                                  {
                                    'externalRedirectUri':
                                        'peertube://joinpeertube.org/openid-loading',
                                  },
                                );
                                launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              },
                              child: Text(
                                config.plugin.registeredExternalAuths
                                    .firstWhere(
                                      (e) =>
                                          e.npmName ==
                                          'peertube-plugin-auth-openid-connect',
                                    )
                                    .authDisplayName,
                              ),
                            ),
                          ],
                        ),
                      //
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
