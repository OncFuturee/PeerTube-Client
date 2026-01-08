import 'package:peertube/features/moderation/abuse_datasource.dart';
import 'package:peertube/features/moderation/abuse_service.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'abuse_providers.g.dart';

@riverpod
AbuseDatasource abuseDatasource(Ref ref) => AbuseDatasource(
  currentPlatform:
      ref.watch(currentPlatformNonNullableProvider) as CurrentPlatformModel,
  httpService: ref.watch(httpServiceProvider),
);

@riverpod
AbuseService abuseService(Ref ref) =>
    AbuseService(abuseDatasource: ref.watch(abuseDatasourceProvider));
