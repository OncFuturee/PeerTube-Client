import 'package:peertube/shared/preferences/user_preferences_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'platfrom_providers.g.dart';

@riverpod
class ShowDialogGoPlatform extends _$ShowDialogGoPlatform {
  @override
  bool build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final bool? showDialogGoPlatform = sharedUtility.showDialogGoPlatform;
    listenSelf((bool? prev, bool curr) {
      sharedUtility.setShowDialogGoPlatform(curr);
    });
    return showDialogGoPlatform ?? true;
  }

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}
