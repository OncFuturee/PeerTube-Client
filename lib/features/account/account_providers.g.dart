// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(accountDatasource)
const accountDatasourceProvider = AccountDatasourceProvider._();

final class AccountDatasourceProvider
    extends
        $FunctionalProvider<
          AccountDatasource,
          AccountDatasource,
          AccountDatasource
        >
    with $Provider<AccountDatasource> {
  const AccountDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountDatasourceHash();

  @$internal
  @override
  $ProviderElement<AccountDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountDatasource create(Ref ref) {
    return accountDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountDatasource>(value),
    );
  }
}

String _$accountDatasourceHash() => r'9644fddc6dd0e912a67c713c90aa2f107e355e92';

@ProviderFor(totalVideoChannels)
const totalVideoChannelsProvider = TotalVideoChannelsFamily._();

final class TotalVideoChannelsProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  const TotalVideoChannelsProvider._({
    required TotalVideoChannelsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'totalVideoChannelsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$totalVideoChannelsHash();

  @override
  String toString() {
    return r'totalVideoChannelsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as String;
    return totalVideoChannels(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TotalVideoChannelsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$totalVideoChannelsHash() =>
    r'944e552b5738e3a065d3f4e46ca07cf381f9ac49';

final class TotalVideoChannelsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, String> {
  const TotalVideoChannelsFamily._()
    : super(
        retry: null,
        name: r'totalVideoChannelsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TotalVideoChannelsProvider call(String channelHandle) =>
      TotalVideoChannelsProvider._(argument: channelHandle, from: this);

  @override
  String toString() => r'totalVideoChannelsProvider';
}

@ProviderFor(accountDetails)
const accountDetailsProvider = AccountDetailsFamily._();

final class AccountDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AccountDetails>,
          AccountDetails,
          FutureOr<AccountDetails>
        >
    with $FutureModifier<AccountDetails>, $FutureProvider<AccountDetails> {
  const AccountDetailsProvider._({
    required AccountDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'accountDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$accountDetailsHash();

  @override
  String toString() {
    return r'accountDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AccountDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AccountDetails> create(Ref ref) {
    final argument = this.argument as String;
    return accountDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AccountDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$accountDetailsHash() => r'457e43a063b4712202122215924cafc4c2f38436';

final class AccountDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AccountDetails>, String> {
  const AccountDetailsFamily._()
    : super(
        retry: null,
        name: r'accountDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AccountDetailsProvider call(String accountHandle) =>
      AccountDetailsProvider._(argument: accountHandle, from: this);

  @override
  String toString() => r'accountDetailsProvider';
}
