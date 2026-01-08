import 'package:peertube/shared/config/config_datasource.dart';
import 'package:peertube/shared/current_platform/current_platform_models.dart';

class ConfigService {
  final ConfigDatasource config;

  ConfigService({required this.config});

  Future<CurrentPlatformModel> getPlatformInformation(String host) async {
    PlatformAPI platformAPI = await config.about(host);
    return CurrentPlatformModel.fromAPI(host: host, platformAPI: platformAPI);
  }
}
