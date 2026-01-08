import 'dart:async';

import 'package:peertube/features/account/connected_account/connected_account_model.dart';
import 'package:peertube/features/account/connected_account/connected_account_service.dart';
// import 'package:peertube/features/notification/notification_providers.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

part 'connected_account_providers.g.dart';

@Riverpod(keepAlive: true)
class CurrentConnectedAccount extends _$CurrentConnectedAccount {
  @override
  Future<ConnectedAccountSQL> build() async {
    final accountService = ref.read(connectedAccountServiceProvider);
    late ConnectedAccountSQL newAccount;
    final favoriteAccount = await accountService.getFavoriteAccount();
    if (favoriteAccount != null) {
      newAccount = favoriteAccount;
    } else {
      newAccount = await accountService.getLocalAccount();
    }
    await ref.read(connectedAccountServiceProvider).updateLastAccessForIds([
      newAccount.id!,
    ]);
    listenSelf((previous, next) {
      Sentry.configureScope((scope) {
        scope.setContexts('account', {
          'isLocal': next.value?.isLocal,
          'host': next.value?.host,
        });
      });
    });
    return newAccount;
  }

  Future<void> loadCurrentAccount(int id) async {
    final lastAccount = state.value;
    if (lastAccount == null) {
      throw StateError('No current account found in state.');
    }
    if (!lastAccount.isLocal) {
      final db = ref.read(databaseProvider);
      final result = await db.query(
        'VideoUpload',
        where: 'accountId = ? AND status = ?',
        whereArgs: [lastAccount.id!, UploadStatus.inProgress.index],
        limit: 1,
      );
      if (result.isNotEmpty) {
        throw UploadInProgressException();
      }
    }

    await ref.read(selectedVideoDetailsProvider.notifier).clear();
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      ref.invalidate(searchVideosFilterProvider(screen: 'explore'));
      ref.invalidate(platformFilterProvider(screen: 'explore'));
      ref.invalidate(platformFilterProvider(screen: 'addPlatform'));
      ref.invalidate(searchVideosFilterProvider(screen: 'home'));
      ref.invalidate(videoFilterProvider(screen: 'librarySubscription'));

      ref.invalidate(asyncSubscriptionProvider);
      final newAccount = await ref
          .read(connectedAccountServiceProvider)
          .getAccountById(id);

      await ref
          .read(currentPlatformProvider.notifier)
          .loadLastPlatform(lastAccount: lastAccount, nextAccount: newAccount);

      await ref.read(connectedAccountServiceProvider).updateLastAccessForIds([
        lastAccount.id,
        newAccount.id,
      ]);

      ref.read(forceReconnectProvider.notifier).update((state) => null);
      return newAccount;
    });
  }

  Future<void> deleteCurrentAccount() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final accountService = ref.read(connectedAccountServiceProvider);
      ref.invalidate(platformHistoryProvider);
      late ConnectedAccountSQL newAccount;
      final favoriteAccount = await accountService.getFavoriteAccount();
      if (favoriteAccount != null) {
        newAccount = favoriteAccount;
      } else {
        newAccount = await accountService.getLocalAccount();
      }
      await ref
          .read(currentPlatformProvider.notifier)
          .loadLastPlatform(nextAccount: newAccount);
      await ref.read(connectedAccountServiceProvider).updateLastAccessForIds([
        newAccount.id!,
      ]);
      return newAccount;
    });
  }
}

@Riverpod(keepAlive: true)
ConnectedAccountService connectedAccountService(Ref ref) =>
    ConnectedAccountService(
      sharedUtility: ref.watch(sharedUtilityProvider),
      database: ref.watch(databaseProvider),
    );
