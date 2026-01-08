import 'dart:async';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/history/platform_history_providers.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/config/config_datasource.dart';
import 'package:peertube/shared/config/config_providers.dart';
import 'package:peertube/shared/current_platform/current_platform_models.dart';
import 'package:peertube/shared/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

part 'current_platform_providers.g.dart';

@Riverpod(keepAlive: true)
class CurrentPlatform extends _$CurrentPlatform {
  @override
  CurrentPlatformModel? build() {
    listenSelf((previous, next) {
      Sentry.configureScope((scope) {
        scope.setContexts('currentPlatform', {'host': next?.host});
      });
    });
    return null;
  }

  Future<CurrentPlatformModel?> _loadCurrentPlatform(String host) async {
    if (state == null || state!.host != host) {
      await ref.read(configServiceProvider).getPlatformInformation(host).then((
        value,
      ) {
        state = value;
      });
    }
    return state;
  }

  Future<bool> updateCurrentPlatform({
    required String host,
    ConnectedAccountSQL? lastAccount,
    required ConnectedAccountSQL nextAccount,
  }) async {
    try {
      final currentPlatform = state;
      final newPlatform = await _loadCurrentPlatform(host);

      if (newPlatform == null) return false;

      if (ref.read(selectedVideoDetailsProvider) != null &&
          ((lastAccount != null && lastAccount.isLocal) &&
              nextAccount.isLocal)) {
        await ref.read(selectedVideoDetailsProvider.notifier).clear();
      }

      final platformHistoryNotifier = ref.read(
        platformHistoryProvider.notifier,
      );

      if (lastAccount != null && currentPlatform != null) {
        await ref
            .read(platformHistoryServiceProvider)
            .updateLastAccessByHost(
              currentPlatform.host.toString(),
              lastAccount,
            );
      }
      final platformInDB = await ref
          .read(platformHistoryServiceProvider)
          .getPlatformByHost(host, nextAccount);

      if (lastAccount?.id != nextAccount.id) {
        await platformHistoryNotifier.refresh(nextAccount);
      }
      if (platformInDB != null) {
        await ref
            .read(platformHistoryServiceProvider)
            .updateLastAccess(platformInDB);
      } else {
        await platformHistoryNotifier.addPlatform(
          name: newPlatform.name,
          host: host,
          avatarUrl: (newPlatform.avatars.isEmpty
              ? null
              : buildUri(host, newPlatform.avatars[0].path).toString()),
          account: nextAccount,
        );
      }
      return true;
    } on PlatformUnreachableException {
      return false;
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<bool> loadPlatformFromLocalAccount(String host) async {
    final localAccount = await ref
        .read(connectedAccountServiceProvider)
        .getLocalAccount();
    return await updateCurrentPlatform(
      host: host,
      lastAccount: localAccount,
      nextAccount: localAccount,
    );
  }

  Future<void> loadLastPlatform({
    ConnectedAccountSQL? lastAccount,
    required ConnectedAccountSQL nextAccount,
  }) async {
    final lastPlatform = await ref
        .read(platformHistoryServiceProvider)
        .getLastPlatform(nextAccount);

    if (lastPlatform != null) {
      await updateCurrentPlatform(
        host: lastPlatform.host,
        lastAccount: lastAccount,
        nextAccount: nextAccount,
      );
    } else if (nextAccount.isLocal) {
      return;
    } else {
      await updateCurrentPlatform(
        host: nextAccount.host,
        lastAccount: lastAccount,
        nextAccount: nextAccount,
      );
    }
  }
}

@Riverpod(keepAlive: true)
dynamic currentPlatformNonNullable(Ref ref) {
  final nullableValue = ref.watch(currentPlatformProvider);

  if (nullableValue == null) {
    throw StateError(
      'The value of the currentPlatformNonNullableProvider must not be null',
    );
  }
  return nullableValue;
}
