import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/video/subscription/subscription_datasource.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'subscription_providers.g.dart';

@Riverpod(keepAlive: true)
SubscriptionDatasource subscriptionDatasource(Ref ref) =>
    SubscriptionDatasource(
      asyncAccount: ref.watch(currentConnectedAccountProvider.future),
      videoDatasource: ref.watch(videoDatasourceProvider),
      httpService: ref.watch(httpServiceProvider),
    );

@Riverpod(keepAlive: true)
class AsyncSubscription extends _$AsyncSubscription {
  @override
  Future<List<VideoChannelDetails>> build() async {
    return _fetchSubscriptions();
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(() async {
      return _fetchSubscriptions();
    });
  }

  Future<void> addSubscription(String subscriptionHandle) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(subscriptionDatasourceProvider)
          .addSubscription(subscriptionHandle);
      return _fetchSubscriptions();
    });
  }

  Future<void> deleteSubscription(String subscriptionHandle) async {
    state = await AsyncValue.guard(() async {
      await ref
          .read(subscriptionDatasourceProvider)
          .deleteSubscription(subscriptionHandle);
      return _fetchSubscriptions();
    });
  }

  Future<List<VideoChannelDetails>> _fetchSubscriptions() async {
    final subscriptionsDatasource = ref.read(subscriptionDatasourceProvider);
    final config = await ref.watch(
      configServerProvider(
        host: await ref.read(networkServiceProvider).getHost(),
      ).future,
    );

    ChannelSortCriteria? sort;
    if (compareVersions(config.serverVersion, '7.1.0') >= 0) {
      sort = ChannelSortCriteria.channelUpdatedAtDesc;
    }
    return await subscriptionsDatasource.fetchChannelSubscriptions(
      ChannelParams.defaultParams().copyWith(sort: sort),
    );
  }
}
