import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'controls_providers.g.dart';

@Riverpod(keepAlive: true)
class ShowControls extends _$ShowControls {
  Timer? _hideControlsTimer;

  @override
  bool build() {
    ref.onDispose(() {
      _hideControlsTimer?.cancel();
    });
    return true;
  }

  void showTemporarily({Duration duration = const Duration(seconds: 2)}) {
    state = true;
    _resetHideControlsTimer(duration);
  }

  void showPermanently() {
    _hideControlsTimer?.cancel();
    state = true;
  }

  void hide() {
    _hideControlsTimer?.cancel();
    state = false;
  }

  void _resetHideControlsTimer(Duration duration) {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(duration, () {
      state = false;
    });
  }
}
