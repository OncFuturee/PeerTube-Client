import 'package:peertube/features/account/account_datasource.dart';
import 'package:peertube/features/account/account_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_providers.g.dart';

@riverpod
AccountDatasource accountDatasource(Ref ref) => AccountDatasource(
  network: ref.watch(networkServiceProvider),
  httpService: ref.watch(httpServiceProvider),
);

@riverpod
Future<int> totalVideoChannels(Ref ref, String channelHandle) async =>
    ref.read(accountDatasourceProvider).getTotalVideoChannels(channelHandle);

@riverpod
Future<AccountDetails> accountDetails(Ref ref, String accountHandle) async =>
    ref.read(accountDatasourceProvider).fetchAccount(accountHandle);
