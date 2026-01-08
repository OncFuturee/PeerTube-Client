// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
const sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  const SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'6bbc55d4dc38d5979ff916112845bcc4a4a3a1ea';

@ProviderFor(sharedUtility)
const sharedUtilityProvider = SharedUtilityProvider._();

final class SharedUtilityProvider
    extends $FunctionalProvider<SharedUtility, SharedUtility, SharedUtility>
    with $Provider<SharedUtility> {
  const SharedUtilityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedUtilityProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedUtilityHash();

  @$internal
  @override
  $ProviderElement<SharedUtility> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SharedUtility create(Ref ref) {
    return sharedUtility(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedUtility value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedUtility>(value),
    );
  }
}

String _$sharedUtilityHash() => r'601ad799a3a2e4ee14d2e5155f7aaa02d9ed045e';

@ProviderFor(userPreferencesService)
const userPreferencesServiceProvider = UserPreferencesServiceProvider._();

final class UserPreferencesServiceProvider
    extends
        $FunctionalProvider<
          UserPreferencesService,
          UserPreferencesService,
          UserPreferencesService
        >
    with $Provider<UserPreferencesService> {
  const UserPreferencesServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userPreferencesServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userPreferencesServiceHash();

  @$internal
  @override
  $ProviderElement<UserPreferencesService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserPreferencesService create(Ref ref) {
    return userPreferencesService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserPreferencesService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserPreferencesService>(value),
    );
  }
}

String _$userPreferencesServiceHash() =>
    r'5776dbd14a1b2f1b30b606989a55ac9031d98140';

@ProviderFor(MyLocale)
const myLocaleProvider = MyLocaleProvider._();

final class MyLocaleProvider extends $NotifierProvider<MyLocale, Locale> {
  const MyLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myLocaleHash();

  @$internal
  @override
  MyLocale create() => MyLocale();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$myLocaleHash() => r'44f31b8587a51360853727933600b9f9bc2a388b';

abstract class _$MyLocale extends $Notifier<Locale> {
  Locale build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Locale, Locale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Locale, Locale>,
              Locale,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(Onboarding)
const onboardingProvider = OnboardingProvider._();

final class OnboardingProvider extends $NotifierProvider<Onboarding, bool> {
  const OnboardingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingHash();

  @$internal
  @override
  Onboarding create() => Onboarding();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$onboardingHash() => r'5c14c415eeec96470a4ee640e94419c52d8a1c65';

abstract class _$Onboarding extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SelectedCategories)
const selectedCategoriesProvider = SelectedCategoriesProvider._();

final class SelectedCategoriesProvider
    extends $NotifierProvider<SelectedCategories, List<String>> {
  const SelectedCategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoriesHash();

  @$internal
  @override
  SelectedCategories create() => SelectedCategories();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$selectedCategoriesHash() =>
    r'bcc98dac465a41ef2839976ee742bf0c82fd68a0';

abstract class _$SelectedCategories extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SelectedTags)
const selectedTagsProvider = SelectedTagsProvider._();

final class SelectedTagsProvider
    extends $NotifierProvider<SelectedTags, List<String>> {
  const SelectedTagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedTagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedTagsHash();

  @$internal
  @override
  SelectedTags create() => SelectedTags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$selectedTagsHash() => r'22ae8e0f13924dad1aab348db9a4efbc4a52173e';

abstract class _$SelectedTags extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(DownloadPath)
const downloadPathProvider = DownloadPathProvider._();

final class DownloadPathProvider
    extends $NotifierProvider<DownloadPath, String?> {
  const DownloadPathProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadPathProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadPathHash();

  @$internal
  @override
  DownloadPath create() => DownloadPath();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$downloadPathHash() => r'607b6780017a5235d975c948a9188cc2199246c4';

abstract class _$DownloadPath extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
