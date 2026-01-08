// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subscriptionDatasource)
const subscriptionDatasourceProvider = SubscriptionDatasourceProvider._();

final class SubscriptionDatasourceProvider
    extends
        $FunctionalProvider<
          SubscriptionDatasource,
          SubscriptionDatasource,
          SubscriptionDatasource
        >
    with $Provider<SubscriptionDatasource> {
  const SubscriptionDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subscriptionDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subscriptionDatasourceHash();

  @$internal
  @override
  $ProviderElement<SubscriptionDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubscriptionDatasource create(Ref ref) {
    return subscriptionDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubscriptionDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubscriptionDatasource>(value),
    );
  }
}

String _$subscriptionDatasourceHash() =>
    r'7b0c409e12a9a9455af08bc6135aeb2fde494949';

@ProviderFor(AsyncSubscription)
const asyncSubscriptionProvider = AsyncSubscriptionProvider._();

final class AsyncSubscriptionProvider
    extends
        $AsyncNotifierProvider<AsyncSubscription, List<VideoChannelDetails>> {
  const AsyncSubscriptionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncSubscriptionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncSubscriptionHash();

  @$internal
  @override
  AsyncSubscription create() => AsyncSubscription();
}

String _$asyncSubscriptionHash() => r'9d11d7f674e5a17fd7ef0e21805e066dc4d29c04';

abstract class _$AsyncSubscription
    extends $AsyncNotifier<List<VideoChannelDetails>> {
  FutureOr<List<VideoChannelDetails>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<VideoChannelDetails>>,
              List<VideoChannelDetails>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<VideoChannelDetails>>,
                List<VideoChannelDetails>
              >,
              AsyncValue<List<VideoChannelDetails>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
