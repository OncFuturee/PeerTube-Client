import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/history/history_datasource.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'history_providers.g.dart';

@riverpod
HistoryDatasource historyDatasource(Ref ref) => HistoryDatasource(
  asyncAccount: ref.watch(currentConnectedAccountProvider.future),
  httpService: ref.watch(httpServiceProvider),
);
