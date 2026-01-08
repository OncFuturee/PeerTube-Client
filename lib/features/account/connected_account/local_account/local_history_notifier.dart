import 'package:peertube/features/account/connected_account/local_account/local_account_model.dart';
import 'package:peertube/features/account/connected_account/local_account/local_account_providers.dart';
import 'package:peertube/features/video/video.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_history_notifier.g.dart';

@Riverpod(keepAlive: true)
class LocalHistory extends _$LocalHistory {
  Future<List<LocalHistoryElementSQL>> _fetchHistory() async {
    return await ref.read(localAccountServiceProvider).getHistory();
  }

  @override
  Future<List<LocalHistoryElementSQL>> build() async {
    return await _fetchHistory();
  }

  Future<void> addToHistory(
    VideoAbstract video,
    String host,
    int currentPosition,
  ) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(localAccountServiceProvider)
          .addVideoToHistory(
            host: host,
            video: video,
            currentPosition: currentPosition,
          );
      return _fetchHistory();
    });
  }

  Future<void> removeFromHistory(LocalHistoryElementSQL element) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(localAccountServiceProvider)
          .removeFromHistory(element: element);
      return _fetchHistory();
    });
  }

  Future<void> clearHistory() async {
    state = await AsyncValue.guard(() async {
      await ref.read(localAccountServiceProvider).deleleAllHistory();
      return _fetchHistory();
    });
  }

  Future<void> updateCurrentPosition(String videoUuid, int newPosition) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(localAccountServiceProvider)
          .updateCurrentPosition(
            videoUuid: videoUuid,
            currentPosition: newPosition,
          );
      return _fetchHistory();
    });
  }
}
