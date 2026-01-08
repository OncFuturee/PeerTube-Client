import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user_datasource.dart';
import 'package:peertube/features/user/user_model.dart';
import 'package:peertube/features/user/user_service.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/config/config_providers.dart';
import 'package:peertube/shared/network/network_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_providers.g.dart';

@Riverpod(keepAlive: true)
UserDatasource userDatasource(Ref ref) => UserDatasource(
  asyncAccount: ref.watch(currentConnectedAccountProvider.future),
  http: ref.watch(httpServiceProvider),
  videoDatasource: ref.watch(videoDatasourceProvider),
);

@Riverpod(keepAlive: true)
UserService userService(Ref ref) => UserService(
  user: ref.watch(userDatasourceProvider),
  asyncConfig: ref.watch(currentConfigServerProvider.future),
);

@Riverpod(keepAlive: true)
Future<User?> myUser(Ref ref) async {
  final account = await ref.watch(currentConnectedAccountProvider.future);
  if (account.isLocal) {
    return null;
  }
  return ref.read(userDatasourceProvider).getMyUser();
}
