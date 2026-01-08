// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistTypeDetail _$PlaylistTypeDetailFromJson(Map<String, dynamic> json) =>
    PlaylistTypeDetail(
      id: $enumDecode(_$PlaylistTypeEnumMap, json['id']),
      label: json['label'] as String,
    );

Map<String, dynamic> _$PlaylistTypeDetailToJson(PlaylistTypeDetail instance) =>
    <String, dynamic>{
      'id': _$PlaylistTypeEnumMap[instance.id]!,
      'label': instance.label,
    };

const _$PlaylistTypeEnumMap = {
  PlaylistType.regular: 1,
  PlaylistType.watchLater: 2,
};

PlaylistPrivacyDetail _$PlaylistPrivacyDetailFromJson(
  Map<String, dynamic> json,
) => PlaylistPrivacyDetail(
  id: $enumDecode(_$PlaylistPrivacyEnumMap, json['id']),
  label: json['label'] as String,
);

Map<String, dynamic> _$PlaylistPrivacyDetailToJson(
  PlaylistPrivacyDetail instance,
) => <String, dynamic>{
  'id': _$PlaylistPrivacyEnumMap[instance.id]!,
  'label': instance.label,
};

const _$PlaylistPrivacyEnumMap = {
  PlaylistPrivacy.public: 1,
  PlaylistPrivacy.unlisted: 2,
  PlaylistPrivacy.private: 3,
};

Playlist _$PlaylistFromJson(Map<String, dynamic> json) => Playlist(
  id: (json['id'] as num).toInt(),
  uuid: json['uuid'] as String,
  shortUUID: json['shortUUID'] as String,
  displayName: json['displayName'] as String,
  privacy: PlaylistPrivacyDetail.fromJson(
    json['privacy'] as Map<String, dynamic>,
  ),
  isLocal: json['isLocal'] as bool,
  type: PlaylistTypeDetail.fromJson(json['type'] as Map<String, dynamic>),
  thumbnailPath: json['thumbnailPath'] as String?,
  embedPath: json['embedPath'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  description: json['description'] as String?,
  videosLength: (json['videosLength'] as num).toInt(),
  ownerAccount: Account.fromJson(json['ownerAccount'] as Map<String, dynamic>),
  videoChannel: json['videoChannel'] == null
      ? null
      : VideoChannel.fromJson(json['videoChannel'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlaylistToJson(Playlist instance) => <String, dynamic>{
  'id': instance.id,
  'uuid': instance.uuid,
  'shortUUID': instance.shortUUID,
  'displayName': instance.displayName,
  'description': instance.description,
  'isLocal': instance.isLocal,
  'type': instance.type,
  'privacy': instance.privacy,
  'thumbnailPath': instance.thumbnailPath,
  'embedPath': instance.embedPath,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'videosLength': instance.videosLength,
  'ownerAccount': instance.ownerAccount,
  'videoChannel': instance.videoChannel,
};

PlaylistElement _$PlaylistElementFromJson(Map<String, dynamic> json) =>
    PlaylistElement(
      playlistElementId: (json['playlistElementId'] as num).toInt(),
      playlistId: (json['playlistId'] as num).toInt(),
      stopTimestamp: (json['stopTimestamp'] as num?)?.toInt(),
      startTimestamp: (json['startTimestamp'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PlaylistElementToJson(PlaylistElement instance) =>
    <String, dynamic>{
      'playlistElementId': instance.playlistElementId,
      'playlistId': instance.playlistId,
      'startTimestamp': instance.startTimestamp,
      'stopTimestamp': instance.stopTimestamp,
    };

VideoPlaylistElement _$VideoPlaylistElementFromJson(
  Map<String, dynamic> json,
) => VideoPlaylistElement(
  id: (json['id'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  stopTimestamp: (json['stopTimestamp'] as num?)?.toInt(),
  startTimestamp: (json['startTimestamp'] as num?)?.toInt(),
  video: Video.fromJson(json['video'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VideoPlaylistElementToJson(
  VideoPlaylistElement instance,
) => <String, dynamic>{
  'id': instance.id,
  'position': instance.position,
  'startTimestamp': instance.startTimestamp,
  'stopTimestamp': instance.stopTimestamp,
  'video': instance.video,
};
