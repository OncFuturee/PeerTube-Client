import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/history/platform_history_model.dart';
import 'package:peertube/features/platform/history/platform_history_service.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'platform_history_providers.g.dart';

@Riverpod(keepAlive: true)
class PlatformHistory extends _$PlatformHistory {
  @override
  Future<List<PlatformHistoryElementSQL>> build() async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    return await _fetchHistory(account);
  }

  Future<void> refresh(ConnectedAccountSQL account) async {
    state = await AsyncValue.guard(() async {
      return _fetchHistory(account);
    });
  }

  Future<void> addPlatform({
    required String host,
    required String name,
    required ConnectedAccountSQL account,
    String? avatarUrl,
  }) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(platformHistoryServiceProvider)
          .addPlatformToHistory(
            host: host,
            name: name,
            account: account,
            avatarUrl: avatarUrl,
          );
      return _fetchHistory(account);
    });
  }

  Future<void> delete(PlatformHistoryElementSQL platform) async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    if (platform.id != null) {
      state = await AsyncValue.guard(() async {
        await ref.read(platformHistoryServiceProvider).delete(platform.id!);
        return _fetchHistory(account);
      });
    }
  }

  Future<void> addBookmark(PlatformHistoryElementSQL platform) async {
    final account = await ref.read(currentConnectedAccountProvider.future);

    state = await AsyncValue.guard(() async {
      await ref.read(platformHistoryServiceProvider).addToBookmarks(platform);
      return _fetchHistory(account);
    });
  }

  Future<void> removeBookmark(PlatformHistoryElementSQL platform) async {
    final account = await ref.read(currentConnectedAccountProvider.future);

    state = await AsyncValue.guard(() async {
      await ref
          .read(platformHistoryServiceProvider)
          .removeFromBookmarks(platform);
      return _fetchHistory(account);
    });
  }

  Future<List<PlatformHistoryElementSQL>> _fetchHistory(
    ConnectedAccountSQL account,
  ) async {
    return ref.read(platformHistoryServiceProvider).getPlatforms(account);
  }
}

@Riverpod(keepAlive: true)
PlatformHistoryService platformHistoryService(Ref ref) =>
    PlatformHistoryService(
      sharedUtility: ref.watch(sharedUtilityProvider),
      database: ref.watch(databaseProvider),
    );

@riverpod
class ShowDialogRemovePlatform extends _$ShowDialogRemovePlatform {
  @override
  bool build() {
    SharedUtility sharedUtility = ref.watch(sharedUtilityProvider);
    bool? showDialogRemovePlatform = sharedUtility.showDialogRemovePlatform;

    listenSelf((bool? prev, bool curr) {
      sharedUtility.setShowDialogRemovePlatform(curr);
    });

    return showDialogRemovePlatform ?? true;
  }

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}
