import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filters_providers.g.dart';

@Riverpod(keepAlive: true)
class FilterByMyInterestsSwitch extends _$FilterByMyInterestsSwitch {
  @override
  bool build() {
    listenSelf((bool? prev, bool curr) {
      if (prev != curr && prev != null) {
        final videoNotifier = ref.read(
          searchVideosFilterProvider(screen: 'explore').notifier,
        );
        final platformNotifier = ref.read(
          platformFilterProvider(screen: 'explore').notifier,
        );

        if (curr) {
          videoNotifier.applyInterests();
          platformNotifier.applyInterests();
        } else {
          videoNotifier.cancelInterests();
          platformNotifier.cancelInterests();
        }
      }
    });

    return false;
  }

  @override
  set state(bool newState) => super.state = newState;

  bool update(bool Function(bool state) cb) => state = cb(state);
}
