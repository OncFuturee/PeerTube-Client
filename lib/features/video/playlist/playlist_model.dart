import 'package:json_annotation/json_annotation.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel_model.dart';
import 'package:peertube/features/video/video_model.dart';

part 'playlist_model.g.dart';

enum PlaylistType {
  @JsonValue(1)
  regular,
  @JsonValue(2)
  watchLater,
}

enum PlaylistPrivacy {
  @JsonValue(1)
  public,
  @JsonValue(2)
  unlisted,
  @JsonValue(3)
  private,
}

extension PlaylistPrivacyExtension on PlaylistPrivacy {
  int get value {
    switch (this) {
      case PlaylistPrivacy.public:
        return 1;
      case PlaylistPrivacy.unlisted:
        return 2;
      case PlaylistPrivacy.private:
        return 3;
    }
  }
}

@JsonSerializable()
class PlaylistTypeDetail {
  final PlaylistType id;
  final String label;

  PlaylistTypeDetail({required this.id, required this.label});

  factory PlaylistTypeDetail.fromJson(Map<String, dynamic> json) =>
      _$PlaylistTypeDetailFromJson(json);
  Map<String, dynamic> toJson() => _$PlaylistTypeDetailToJson(this);
}

@JsonSerializable()
class PlaylistPrivacyDetail {
  final PlaylistPrivacy id;
  final String label;

  PlaylistPrivacyDetail({required this.id, required this.label});

  factory PlaylistPrivacyDetail.fromJson(Map<String, dynamic> json) =>
      _$PlaylistPrivacyDetailFromJson(json);
  Map<String, dynamic> toJson() => _$PlaylistPrivacyDetailToJson(this);
}

@JsonSerializable()
class Playlist {
  final int id;
  final String uuid;
  final String shortUUID;
  final String displayName;
  final String? description;
  final bool isLocal;
  final PlaylistTypeDetail type;
  final PlaylistPrivacyDetail privacy;
  final String? thumbnailPath;
  final String? embedPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int videosLength;
  final Account ownerAccount;
  final VideoChannel? videoChannel;

  Playlist({
    required this.id,
    required this.uuid,
    required this.shortUUID,
    required this.displayName,
    required this.privacy,
    required this.isLocal,
    required this.type,
    this.thumbnailPath,
    this.embedPath,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    required this.videosLength,
    required this.ownerAccount,
    this.videoChannel,
  });

  factory Playlist.fromJson(Map<String, dynamic> json) =>
      _$PlaylistFromJson(json);
  Map<String, dynamic> toJson() => _$PlaylistToJson(this);
}

@JsonSerializable()
class PlaylistElement {
  final int playlistElementId;
  final int playlistId;
  final int? startTimestamp;
  final int? stopTimestamp;

  PlaylistElement({
    required this.playlistElementId,
    required this.playlistId,
    this.stopTimestamp,
    this.startTimestamp,
  });

  factory PlaylistElement.fromJson(Map<String, dynamic> json) =>
      _$PlaylistElementFromJson(json);
  Map<String, dynamic> toJson() => _$PlaylistElementToJson(this);
}

@JsonSerializable()
class VideoPlaylistElement {
  final int id;
  final int position;
  final int? startTimestamp;
  final int? stopTimestamp;
  final Video video;

  VideoPlaylistElement({
    required this.id,
    required this.position,
    this.stopTimestamp,
    this.startTimestamp,
    required this.video,
  });

  factory VideoPlaylistElement.fromJson(Map<String, dynamic> json) =>
      _$VideoPlaylistElementFromJson(json);
  Map<String, dynamic> toJson() => _$VideoPlaylistElementToJson(this);
}
