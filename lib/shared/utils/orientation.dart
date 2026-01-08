// Provider qui expose l'orientation actuelle
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:native_device_orientation/native_device_orientation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'orientation.g.dart';

@Riverpod(keepAlive: true)
class CurrentOrientation extends _$CurrentOrientation
    with WidgetsBindingObserver {
  @override
  Orientation build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      WidgetsBinding.instance.removeObserver(this);
    });

    return _getOrientation();
  }

  @override
  void didChangeMetrics() {
    _updateOrientation();
  }

  Orientation _getOrientation() {
    final size =
        WidgetsBinding.instance.platformDispatcher.views.first.physicalSize;
    return size.width > size.height
        ? Orientation.landscape
        : Orientation.portrait;
  }

  void _updateOrientation() {
    final newOrientation = _getOrientation();

    if (state != newOrientation) {
      state = newOrientation;
    }
  }
}

@Riverpod(keepAlive: true)
class CurrentNativeOrientation extends _$CurrentNativeOrientation {
  final NativeDeviceOrientationCommunicator _comm =
      NativeDeviceOrientationCommunicator();
  late final StreamSubscription<NativeDeviceOrientation> _sub;

  @override
  NativeDeviceOrientation build() {
    _comm.orientation(useSensor: true).then((o) {
      state = o;
    });
    _sub = _comm.onOrientationChanged(useSensor: true).listen((o) {
      if (state != o) state = o;
    });

    ref.onDispose(() {
      _sub.cancel();
    });

    return NativeDeviceOrientation.unknown;
  }
}
