import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_providers.dart';
import 'package:peertube/shared/auth/auth_providers.dart';
import 'package:peertube/shared/config/config.dart';
import 'package:peertube/shared/current_platform/current_platform_providers.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:peertube/shared/widgets/async_value.dart';
import 'package:peertube/shared/widgets/avatar_builder.dart';
import 'package:peertube/shared/widgets/button.dart';
import 'package:peertube/shared/widgets/dialog.dart';
import 'package:peertube/shared/widgets/future_builder.dart';
import 'package:peertube/shared/widgets/popup_menu.dart';
import 'package:peertube/shared/widgets/snackbar.dart';
import 'package:url_launcher/url_launcher.dart';

class ContextualAppBarTitle extends ConsumerWidget {
  const ContextualAppBarTitle({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) {
        return account.isLocal
            ? Text(
                ref.read(currentPlatformNonNullableProvider).name,
                overflow: TextOverflow.ellipsis,
              )
            : AsyncValueWidget(
                value: ref.watch(platformProvider(account.host)),
                dataBuilder: (platform) {
                  return Text(platform.name, overflow: TextOverflow.ellipsis);
                },
              );
      },
    );
  }
}

class AccountAction extends ConsumerWidget {
  const AccountAction({super.key});

  @override
  Widget build(context, ref) {
    final colorScheme = Theme.of(context).colorScheme;
    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) => Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Semantics(
          label: t(context)!.manageAccounts,
          child: GestureDetector(
            onTap: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (BuildContext context) {
                return AccountModal();
              },
            ),
            child: SizedBox(
              height: 48,
              width: 48,
              child: Stack(
                children: [
                  account.isLocal
                      ? Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.0),
                            image: const DecorationImage(
                              image: AssetImage(
                                'assets/sepia/local_account_avatar.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : AvatarBuilder(
                          host: '',
                          name: account.displayName,
                          size: 36,
                          avatarUrl: account.avatarUrl,
                          borderRadius: 20.0,
                        ),
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: colorScheme.surface),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Icon(
                          LucideIcons.menu,
                          size: 18,
                          color: colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AccountModal extends ConsumerWidget {
  const AccountModal({super.key});

  @override
  Widget build(context, ref) {
    return AsyncValueWidget(
      value: ref.watch(currentConnectedAccountProvider),
      dataBuilder: (account) {
        bool isLocal = account.isLocal;
        return DraggableScrollableSheet(
          expand: false,
          snap: true,
          initialChildSize: 0.75,
          maxChildSize: 0.95,
          snapSizes: [0.75, 0.95],
          builder: (BuildContext context, ScrollController scrollController) {
            final colorScheme = Theme.of(context).colorScheme;
            final textTheme = Theme.of(context).textTheme;
            final currentPlatform = ref.watch(currentPlatformProvider);
            return SingleChildScrollView(
              controller: scrollController,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: colorScheme.secondary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24.0),
                    topRight: Radius.circular(24.0),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.only(top: 24, bottom: 16),
                        height: 4.0,
                        width: 32.0,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 48.0),
                            child: Text(
                              t(context)!.myAccounts,
                              style: textTheme.titleLarge,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(0.0),
                          child: IconButton(
                            onPressed: () => showDialog(
                              context: context,
                              builder: (context) => CustomDialog(
                                content: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        t(context)!.whatIsALocalAccount,
                                        style: textTheme.titleMedium,
                                      ),
                                      Text(
                                        t(context)!.yourLocalAccountAllowsYouTo,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '• ${t(context)!.yourLocalAccountAllowsYouTo1}',
                                      ),
                                      Text(
                                        '• ${t(context)!.yourLocalAccountAllowsYouTo2}',
                                      ),
                                      Text(
                                        '• ${t(context)!.yourLocalAccountAllowsYouTo3}',
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        t(
                                          context,
                                        )!.thisDataIsOnlyStoredOnYourPhone,
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        t(
                                          context,
                                        )!.connectedAccountDescriptionAppbarDialog,
                                      ),
                                      const SizedBox(height: 16),
                                      Center(
                                        child: UnderlinedTextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            ref
                                                .read(
                                                  showLoginDialogProvider
                                                      .notifier,
                                                )
                                                .update((_) => true);
                                            GoRouter.of(
                                              context,
                                            ).push('/explore/platforms');
                                          },
                                          text: t(context)!.discoverPlatforms,
                                          textStyle: textTheme.displayMedium!,
                                          alignment: Alignment.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            icon: Icon(
                              LucideIcons.helpCircle,
                              semanticLabel: t(context)!.showInformation,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      t(context)!.activeAccount,
                      style: textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 24),
                          width: MediaQuery.of(context).size.width * .95,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(4.0),
                            ),
                            color: colorScheme.surfaceContainerHighest,
                          ),
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.topRight,
                                child: isLocal
                                    ? IconButton(
                                        onPressed: () => GoRouter.of(
                                          context,
                                        ).push('/settings'),
                                        icon: Icon(
                                          LucideIcons.settings,
                                          semanticLabel: t(
                                            context,
                                          )!.accessAccountSettings,
                                        ),
                                      )
                                    : CustomPopupMenuButton<String>(
                                        iconSize: 24,
                                        iconColor: colorScheme.onSecondary,
                                        onSelected: (value) async {
                                          switch (value) {
                                            case 'settings':
                                              GoRouter.of(
                                                context,
                                              ).push('/settings');
                                              break;
                                            case 'favorite':
                                              if (!account.isLocal &&
                                                  !account.isFavorite) {
                                                await ref
                                                    .read(
                                                      connectedAccountServiceProvider,
                                                    )
                                                    .changeFavoriteAccount(
                                                      account.id!,
                                                    );
                                                ref.invalidate(
                                                  currentConnectedAccountProvider,
                                                );
                                              }
                                              break;
                                            case 'logout':
                                              if (!account.isLocal) {
                                                final confirmed = await showDialog<bool>(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return CustomAlertDialog(
                                                      title: t(context)!.logOut,
                                                      textContent: t(
                                                        context,
                                                      )!.youAreAboutToLogOut,
                                                      onConfirm: () async {
                                                        await ref
                                                            .read(
                                                              authServiceProvider,
                                                            )
                                                            .logout(account);
                                                        await ref
                                                            .read(
                                                              currentConnectedAccountProvider
                                                                  .notifier,
                                                            )
                                                            .deleteCurrentAccount();
                                                      },
                                                    );
                                                  },
                                                );
                                                if (confirmed == true) {
                                                  if (context.mounted) {
                                                    GoRouter.of(
                                                      context,
                                                    ).go('/');
                                                  }
                                                }
                                              }
                                              break;
                                          }
                                        },
                                        itemBuilder: (context) =>
                                            <PopupMenuEntry<String>>[
                                              PopupMenuItem<String>(
                                                value: 'settings',
                                                child: ListTile(
                                                  leading: const Icon(
                                                    LucideIcons.settings,
                                                  ),
                                                  title: Text(
                                                    t(context)!.settings,
                                                  ),
                                                ),
                                              ),
                                              if (!account.isLocal &&
                                                  !account.isFavorite)
                                                PopupMenuItem<String>(
                                                  value: 'favorite',
                                                  child: ListTile(
                                                    leading: const Icon(
                                                      LucideIcons.star,
                                                    ),
                                                    title: Text(
                                                      t(
                                                        context,
                                                      )!.setAsFavoriteAccount,
                                                    ),
                                                  ),
                                                ),
                                              if (!account.isLocal)
                                                PopupMenuItem<String>(
                                                  value: 'logout',
                                                  child: ListTile(
                                                    leading: const Icon(
                                                      LucideIcons.logOut,
                                                    ),
                                                    title: Text(
                                                      t(context)!.logOut,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                      ),
                              ),
                              Text(
                                account.isLocal
                                    ? t(context)!.sepiaTheCuttlefish
                                    : account.displayName,
                                style: textTheme.headlineLarge,
                              ),
                              const SizedBox(height: 4),
                              if (isLocal || account.isFavorite)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (account.isLocal ||
                                        account.isFavorite) ...[
                                      Icon(
                                        account.isLocal
                                            ? LucideIcons.smartphone
                                            : LucideIcons.star,
                                      ),
                                      SizedBox(width: 8),
                                    ],
                                    Text(
                                      isLocal
                                          ? t(context)!.localAccount
                                          : t(context)!.favoriteAccount,
                                      style: textTheme.displaySmall!.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                  ],
                                ),
                              const SizedBox(height: 8),
                              if (account.isFavorite) ...[
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: Text(
                                    t(context)!.favoriteAccountDescription,
                                    style: textTheme.displaySmall!.copyWith(
                                      color: colorScheme.onSecondary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(height: 8),
                              ],
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Text(
                                  isLocal
                                      ? t(context)!.localAccountShortDescription
                                      : t(
                                          context,
                                        )!.linkedToThePlatform(account.host),
                                  style: textTheme.displaySmall!.copyWith(
                                    color: colorScheme.onSecondary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(height: 16),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => GoRouter.of(context).push('/settings'),
                          child: Center(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: colorScheme.surfaceContainerHighest,
                                  width: 4,
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: colorScheme.primary,
                                    width: 2,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                ),
                                child: account.isLocal
                                    ? Container(
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            50.0,
                                          ),
                                          border: Border.all(
                                            color: colorScheme
                                                .surfaceContainerHighest,
                                            width: 2,
                                          ),
                                          image: const DecorationImage(
                                            image: AssetImage(
                                              'assets/sepia/local_account_avatar.jpg',
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                    : AvatarBuilder(
                                        host: '',
                                        avatarUrl: account.avatarUrl,
                                        name: account.username,
                                        size: 60,
                                        borderRadius: 50,
                                        borderColor:
                                            colorScheme.surfaceContainerHighest,
                                        borderWidth: 2,
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(t(context)!.yourOtherAccounts),
                    const SizedBox(height: 12),
                    CustomElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        ref
                            .read(showLoginDialogProvider.notifier)
                            .update((_) => true);
                        GoRouter.of(context).push('/explore/platforms');
                      },
                      child: Text(
                        t(context)!.addAnAccount,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (currentPlatform != null &&
                        !(currentPlatform.host.contains(account.host))) ...[
                      SizedBox(height: 18),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.95,
                        child: TextButton(
                          style: ButtonStyle(
                            minimumSize: WidgetStateProperty.all(
                              Size.fromHeight(60),
                            ),
                            shape: WidgetStateProperty.all<OutlinedBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                side: BorderSide(
                                  color: colorScheme.onSecondary,
                                ),
                              ),
                            ),
                          ),
                          onPressed: () async {
                            final config = await ref.read(
                              currentConfigServerProvider.future,
                            );
                            final plugin = config
                                ?.plugin
                                .registeredExternalAuths
                                .firstWhereOrNull(
                                  (e) =>
                                      e.npmName ==
                                      'peertube-plugin-auth-openid-connect',
                                );
                            if (plugin != null &&
                                plugin.version.startsWith('0.') == false &&
                                compareVersions(
                                      config?.serverVersion ?? '0.0.0',
                                      '7.3.0',
                                    ) >=
                                    0 &&
                                config
                                        ?.client
                                        .menu
                                        .login
                                        .redirectOnSingleExternalAuth ==
                                    true) {
                              if (context.mounted) {
                                final url = Uri.https(
                                  currentPlatform.host,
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
                              }
                            } else if (context.mounted) {
                              Navigator.of(context).pop();
                              GoRouter.of(context).push('/login');
                            }
                          },
                          child: Text(
                            t(
                              context,
                            )!.loginToPlatformName(currentPlatform.name),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 18),
                    CustomFutureBuilder(
                      future: ref
                          .watch(connectedAccountServiceProvider)
                          .listAllAccountsByLastAccess(),
                      onData: (accounts) {
                        return ListView.builder(
                          shrinkWrap: true,
                          itemCount: accounts.length,
                          itemBuilder: (context, index) {
                            final accountItem = accounts[index];
                            if (account.username == accountItem.username &&
                                account.host == accountItem.host) {
                              return SizedBox.shrink();
                            }
                            return Container(
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerHigh,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(4.0),
                                ),
                              ),
                              padding: const EdgeInsets.all(8.0),
                              margin: const EdgeInsets.only(bottom: 8.0),
                              child: ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: SizedBox(
                                  width: 55,
                                  height: 55,
                                  child: Stack(
                                    children: [
                                      accountItem.isLocal
                                          ? Container(
                                              height: 55,
                                              width: 55,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),

                                                border: Border.all(
                                                  color: colorScheme
                                                      .surfaceContainerHighest,
                                                  width: 2,
                                                ),
                                                image: const DecorationImage(
                                                  image: AssetImage(
                                                    'assets/sepia/local_account_avatar.jpg',
                                                  ),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            )
                                          : AvatarBuilder(
                                              host: '',
                                              avatarUrl: accountItem.avatarUrl,
                                              name: accountItem.displayName,
                                              size: 55,
                                              borderRadius: 50,
                                              borderColor: colorScheme
                                                  .surfaceContainerHighest,
                                              borderWidth: 2,
                                            ),
                                      if (accountItem.isLocal ||
                                          accountItem.isFavorite)
                                        Positioned(
                                          bottom: 0.0,
                                          right: 0.0,
                                          child: CircleAvatar(
                                            maxRadius: 10.0,
                                            backgroundColor:
                                                colorScheme.onSurfaceVariant,
                                            child: Icon(
                                              accountItem.isLocal
                                                  ? LucideIcons.smartphone
                                                  : LucideIcons.star,
                                              size: 10.0,
                                              color: colorScheme
                                                  .surfaceContainerHigh,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      accountItem.isLocal
                                          ? t(context)!.sepiaTheCuttlefish
                                          : accountItem.displayName,
                                      style: textTheme.displayLarge!.copyWith(
                                        fontFamily: 'Proza Libre',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (accountItem.isLocal)
                                      Text(
                                        t(context)!.localAccount,
                                        style: textTheme.displaySmall!.copyWith(
                                          color: colorScheme.onSecondary,
                                        ),
                                      ),
                                    if (accountItem.isFavorite)
                                      Text(
                                        t(context)!.favoriteAccount,
                                        style: textTheme.displaySmall!.copyWith(
                                          color: colorScheme.onSecondary,
                                        ),
                                      ),
                                  ],
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 6.0),
                                  child: Text(
                                    accountItem.isLocal
                                        ? t(context)!.linkedToThisDevice
                                        : t(context)!.linkedToThePlatform(
                                            accountItem.host,
                                          ),
                                    style: textTheme.displayMedium!.copyWith(
                                      color: colorScheme.onTertiary,
                                    ),
                                  ),
                                ),
                                trailing: CustomPopupMenuButton<String>(
                                  iconSize: 24,
                                  iconColor: colorScheme.onSecondary,
                                  onSelected: (value) async {
                                    switch (value) {
                                      case 'switch':
                                        try {
                                          await ref
                                              .read(
                                                currentConnectedAccountProvider
                                                    .notifier,
                                              )
                                              .loadCurrentAccount(
                                                accountItem.id!,
                                              );
                                        } on UploadInProgressException {
                                          if (context.mounted) {
                                            CustomSnackbar.show(
                                              context,
                                              message: t(
                                                context,
                                              )!.uploadInProgressError,
                                              isSuccess: false,
                                            );
                                          }
                                        }

                                        break;
                                      case 'favorite':
                                        if (!accountItem.isLocal &&
                                            !accountItem.isFavorite) {
                                          await ref
                                              .read(
                                                connectedAccountServiceProvider,
                                              )
                                              .changeFavoriteAccount(
                                                accountItem.id!,
                                              );
                                          ref.invalidate(
                                            currentConnectedAccountProvider,
                                          );
                                        }
                                        break;
                                      case 'delete':
                                        if (!accountItem.isLocal) {
                                          final confirmed = await showDialog<bool>(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return CustomAlertDialog(
                                                title: t(
                                                  context,
                                                )!.deleteThisAccount,
                                                textContent: t(
                                                  context,
                                                )!.youAreAboutToDeleteThisAccount,
                                              );
                                            },
                                          );
                                          if (confirmed == true) {
                                            ref
                                                .read(authServiceProvider)
                                                .logout(accountItem);
                                            if (context.mounted) {
                                              Navigator.of(context).pop();
                                            }
                                          }
                                        }
                                        break;
                                    }
                                  },
                                  itemBuilder: (context) =>
                                      <PopupMenuEntry<String>>[
                                        PopupMenuItem<String>(
                                          value: 'switch',
                                          child: ListTile(
                                            leading: const Icon(
                                              LucideIcons.repeat,
                                            ),
                                            title: Text(
                                              t(context)!.switchToThisAccount,
                                            ),
                                          ),
                                        ),
                                        if (!accountItem.isLocal &&
                                            !accountItem.isFavorite)
                                          PopupMenuItem<String>(
                                            value: 'favorite',
                                            child: ListTile(
                                              leading: const Icon(
                                                LucideIcons.star,
                                              ),
                                              title: Text(
                                                t(
                                                  context,
                                                )!.setAsFavoriteAccount,
                                              ),
                                            ),
                                          ),
                                        if (!accountItem.isLocal)
                                          PopupMenuItem<String>(
                                            value: 'delete',
                                            child: ListTile(
                                              leading: const Icon(
                                                LucideIcons.xCircle,
                                              ),
                                              title: Text(
                                                t(context)!.deleteAccount,
                                              ),
                                            ),
                                          ),
                                      ],
                                ),
                                onTap: () async {
                                  try {
                                    await ref
                                        .read(
                                          currentConnectedAccountProvider
                                              .notifier,
                                        )
                                        .loadCurrentAccount(accountItem.id!);
                                  } on UploadInProgressException {
                                    if (context.mounted) {
                                      CustomSnackbar.show(
                                        context,
                                        message: t(
                                          context,
                                        )!.uploadInProgressError,
                                        isSuccess: false,
                                      );
                                    }
                                  }
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
