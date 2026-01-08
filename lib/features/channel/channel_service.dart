import 'package:peertube/features/channel/channel.dart';

class VideoChannelService {
  final VideoChannelDatasource videoChannelDatasource;
  VideoChannelService({required this.videoChannelDatasource});

  Future<void> updateDisplayName({
    required VideoChannelDetails channel,
    required String displayName,
  }) async {
    await videoChannelDatasource.updateVideoChannel(
      channelHandle: channel.name,
      displayName: displayName,
      description: channel.description,
      support: channel.support,
    );
  }

  Future<void> updateDescription({
    required VideoChannelDetails channel,
    required String? description,
  }) async {
    await videoChannelDatasource.updateVideoChannel(
      channelHandle: channel.name,
      displayName: channel.displayName,
      description: description,
      support: channel.support,
    );
  }

  Future<void> updateSupport({
    required VideoChannelDetails channel,
    required String? support,
  }) async {
    await videoChannelDatasource.updateVideoChannel(
      channelHandle: channel.name,
      displayName: channel.displayName,
      description: channel.description,
      support: support,
    );
  }

  Future<void> createVideoChannel({
    required String displayName,
    required String name,
    String? description,
    String? support,
  }) async {
    await videoChannelDatasource.createVideoChannel(
      displayName: displayName,
      name: name,
      description: description,
      support: support,
    );
  }
}
