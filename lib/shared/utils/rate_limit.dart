// Portions of this file are from Lichess Mobile
// Copyright (c) 2022-2023 Lichess Mobile contributors
// Upstream:  https://github.com/lichess-org/mobile/blob/main/lib/src/utils/rate_limit.dart
// Source revision: 39804d095a009f3c1a1d78b19bc14fd9443db7ff

import 'dart:async';

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer(this.delay);

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void cancel() {
    _timer?.cancel();
  }
}

class Throttler {
  final Duration delay;
  Timer? _timer;

  Throttler(this.delay);

  void call(void Function() action) {
    if (_timer?.isActive ?? false) return;

    _timer?.cancel();
    action();
    _timer = Timer(delay, () {});
  }

  void cancel() {
    _timer?.cancel();
  }
}
