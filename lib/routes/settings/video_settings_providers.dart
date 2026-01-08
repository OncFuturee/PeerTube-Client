import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/preferences/user_preferences_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_settings_providers.g.dart';

@Riverpod(keepAlive: true)
class LocalAutoPlayVideo extends _$LocalAutoPlayVideo {
  @override
  bool build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final bool? autoPlayVideo = sharedUtility.autoPlayVideo;
    listenSelf((bool? prev, bool curr) {
      sharedUtility.setAutoPlayVideo(curr);
    });
    return autoPlayVideo ?? true;
  }

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}

@riverpod
class UserAutoPlayVideo extends _$UserAutoPlayVideo {
  @override
  bool build() {
    final user = ref.watch(myUserProvider).value;
    return user?.autoPlayVideo ?? true;
  }

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}
