import 'package:flutter/material.dart';
import 'package:peertube/shared/preferences/preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@Riverpod(keepAlive: true)
class MyTheme extends _$MyTheme {
  @override
  ThemeMode build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final int themeModeIndex = sharedUtility.currentThemeIndex;
    listenSelf((ThemeMode? prev, ThemeMode curr) {
      sharedUtility.setTheme(curr);
    });
    return ThemeMode.values[themeModeIndex];
  }

  void set(ThemeMode value) => state = value;
  ThemeMode update(ThemeMode Function(ThemeMode state) cb) => state = cb(state);
}
