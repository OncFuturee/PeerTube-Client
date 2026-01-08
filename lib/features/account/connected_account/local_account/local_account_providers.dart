import 'package:peertube/features/account/connected_account/local_account/local_account_service.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_account_providers.g.dart';

@Riverpod(keepAlive: true)
LocalAccountService localAccountService(Ref ref) =>
    LocalAccountService(database: ref.watch(databaseProvider));
