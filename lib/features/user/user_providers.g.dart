// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userDatasource)
const userDatasourceProvider = UserDatasourceProvider._();

final class UserDatasourceProvider
    extends $FunctionalProvider<UserDatasource, UserDatasource, UserDatasource>
    with $Provider<UserDatasource> {
  const UserDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userDatasourceHash();

  @$internal
  @override
  $ProviderElement<UserDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserDatasource create(Ref ref) {
    return userDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserDatasource>(value),
    );
  }
}

String _$userDatasourceHash() => r'420a960486eafefa9a870bee0a3f20fd76114774';

@ProviderFor(userService)
const userServiceProvider = UserServiceProvider._();

final class UserServiceProvider
    extends $FunctionalProvider<UserService, UserService, UserService>
    with $Provider<UserService> {
  const UserServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userServiceHash();

  @$internal
  @override
  $ProviderElement<UserService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserService create(Ref ref) {
    return userService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserService>(value),
    );
  }
}

String _$userServiceHash() => r'6093e42ae4a7ba8298a049e689ee34f46e1e4659';

@ProviderFor(myUser)
const myUserProvider = MyUserProvider._();

final class MyUserProvider
    extends $FunctionalProvider<AsyncValue<User?>, User?, FutureOr<User?>>
    with $FutureModifier<User?>, $FutureProvider<User?> {
  const MyUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myUserHash();

  @$internal
  @override
  $FutureProviderElement<User?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User?> create(Ref ref) {
    return myUser(ref);
  }
}

String _$myUserHash() => r'40488ab37bdb6fef85b405db8aaa4d0ce7bed1ab';
