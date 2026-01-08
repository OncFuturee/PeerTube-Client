import 'dart:io';

import 'package:flutter/material.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/l10n/app_localizations.dart';
import 'package:peertube/shared/preferences/user_preferences.dart';
import 'package:peertube/shared/preferences/user_preferences_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'user_preferences_providers.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError();

@Riverpod(keepAlive: true)
SharedUtility sharedUtility(Ref ref) {
  final sharedPrefs = ref.watch(sharedPreferencesProvider);
  return SharedUtility(sharedPreferences: sharedPrefs);
}

@Riverpod(keepAlive: true)
UserPreferencesService userPreferencesService(Ref ref) =>
    UserPreferencesService(
      sharedUtility: ref.watch(sharedUtilityProvider),
      asyncUser: ref.watch(myUserProvider.future),
    );

@Riverpod(keepAlive: true)
class MyLocale extends _$MyLocale {
  @override
  Locale build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final Locale userLocale = Locale(
      sharedUtility.userCountryCode ?? Platform.localeName.split('_').first,
    );
    listenSelf((Locale? prev, Locale curr) {
      sharedUtility.setUserCountryCode(curr.toString());
    });
    if (AppLocalizations.supportedLocales.contains(userLocale)) {
      return userLocale;
    } else {
      return const Locale('en');
    }
  }

  void set(Locale value) => state = value;
  Locale update(Locale Function(Locale state) cb) => state = cb(state);
}

@Riverpod(keepAlive: true)
class Onboarding extends _$Onboarding {
  @override
  bool build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final bool onboardingCompleted = sharedUtility.onboardingCompleted ?? false;
    listenSelf((bool? prev, bool curr) {
      sharedUtility.setOnboardingCompleted(curr);
    });
    return onboardingCompleted;
  }

  void set(bool value) => state = value;
  bool update(bool Function(bool state) cb) => state = cb(state);
}

@Riverpod(keepAlive: true)
class SelectedCategories extends _$SelectedCategories {
  @override
  List<String> build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final List<String> list = sharedUtility.selectedCategories;
    listenSelf((List<String>? prev, List<String> curr) {
      sharedUtility.setSelectedCategories(curr);
    });
    return list;
  }

  void set(List<String> value) => state = value;
  List<String> update(List<String> Function(List<String> state) cb) =>
      state = cb(state);
}

@Riverpod(keepAlive: true)
class SelectedTags extends _$SelectedTags {
  @override
  List<String> build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final List<String> list = sharedUtility.selectedTags;
    listenSelf((List<String>? prev, List<String> curr) {
      sharedUtility.setSelectedTags(curr);
    });
    return list;
  }

  void set(List<String> value) => state = value;
  List<String> update(List<String> Function(List<String> state) cb) =>
      state = cb(state);
}

@Riverpod(keepAlive: true)
class DownloadPath extends _$DownloadPath {
  @override
  String? build() {
    final sharedUtility = ref.watch(sharedUtilityProvider);
    final path = sharedUtility.downloadPath;

    listenSelf((String? prev, String? curr) {
      if (curr?.isNotEmpty ?? false) {
        sharedUtility.setDownloadPath(curr!);
      }
    });
    return path;
  }

  void set(String value) => state = value;
  String update(String Function(String? state) cb) => state = cb(state);
}
