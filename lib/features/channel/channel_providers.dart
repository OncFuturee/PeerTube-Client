import 'package:peertube/features/channel/channel_datasource.dart';
import 'package:peertube/features/channel/channel_model.dart';
import 'package:peertube/features/channel/channel_service.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'channel_providers.g.dart';

@riverpod
VideoChannelDatasource videoChannelDatasource(Ref ref) =>
    VideoChannelDatasource(
      network: ref.watch(networkServiceProvider),
      httpService: ref.watch(httpServiceProvider),
    );

@riverpod
VideoChannelService videoChannelService(Ref ref) => VideoChannelService(
  videoChannelDatasource: ref.watch(videoChannelDatasourceProvider),
);

@riverpod
Future<VideoChannelDetails> videoChannelDetails(
  Ref ref,
  String channelHandle,
) async {
  return ref
      .read(videoChannelDatasourceProvider)
      .fetchVideoChannel(channelHandle);
}
