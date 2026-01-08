// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Video _$VideoFromJson(Map<String, dynamic> json) => Video(
  id: (json['id'] as num).toInt(),
  uuid: json['uuid'] as String,
  shortUUID: json['shortUUID'] as String,
  name: json['name'] as String,
  category: VideoConstant<int?>.fromJson(
    json['category'] as Map<String, dynamic>,
    (value) => (value as num?)?.toInt(),
  ),
  licence: VideoConstant<int?>.fromJson(
    json['licence'] as Map<String, dynamic>,
    (value) => (value as num?)?.toInt(),
  ),
  language: VideoConstant<String?>.fromJson(
    json['language'] as Map<String, dynamic>,
    (value) => value as String?,
  ),
  privacy: VideoConstant<VideoPrivacy>.fromJson(
    json['privacy'] as Map<String, dynamic>,
    (value) => $enumDecode(_$VideoPrivacyEnumMap, value),
  ),
  nsfw: json['nsfw'] as bool,
  truncatedDescription: json['truncatedDescription'] as String?,
  description: json['description'] as String?,
  isLocal: json['isLocal'] as bool?,
  duration: (json['duration'] as num).toInt(),
  aspectRatio: (json['aspectRatio'] as num?)?.toDouble(),
  views: (json['views'] as num).toInt(),
  viewers: (json['viewers'] as num?)?.toInt(),
  likes: (json['likes'] as num).toInt(),
  dislikes: (json['dislikes'] as num).toInt(),
  thumbnailPath: json['thumbnailPath'] as String?,
  previewPath: json['previewPath'] as String?,
  embedPath: json['embedPath'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  publishedAt: DateTime.parse(json['publishedAt'] as String),
  originallyPublishedAt: json['originallyPublishedAt'] == null
      ? null
      : DateTime.parse(json['originallyPublishedAt'] as String),
  isLive: json['isLive'] as bool,
  account: Account.fromJson(json['account'] as Map<String, dynamic>),
  channel: VideoChannel.fromJson(json['channel'] as Map<String, dynamic>),
  url: Uri.parse(json['url'] as String),
  userHistory: json['userHistory'] == null
      ? null
      : VideoUserHistory.fromJson(json['userHistory'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VideoToJson(Video instance) => <String, dynamic>{
  'id': instance.id,
  'uuid': instance.uuid,
  'shortUUID': instance.shortUUID,
  'name': instance.name,
  'category': instance.category.toJson((value) => value),
  'licence': instance.licence.toJson((value) => value),
  'language': instance.language.toJson((value) => value),
  'privacy': instance.privacy.toJson((value) => _$VideoPrivacyEnumMap[value]!),
  'nsfw': instance.nsfw,
  'truncatedDescription': instance.truncatedDescription,
  'description': instance.description,
  'isLocal': instance.isLocal,
  'duration': instance.duration,
  'aspectRatio': instance.aspectRatio,
  'views': instance.views,
  'viewers': instance.viewers,
  'likes': instance.likes,
  'dislikes': instance.dislikes,
  'thumbnailPath': instance.thumbnailPath,
  'previewPath': instance.previewPath,
  'embedPath': instance.embedPath,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'publishedAt': instance.publishedAt.toIso8601String(),
  'originallyPublishedAt': instance.originallyPublishedAt?.toIso8601String(),
  'isLive': instance.isLive,
  'account': instance.account,
  'channel': instance.channel,
  'url': instance.url.toString(),
  'userHistory': instance.userHistory,
};

const _$VideoPrivacyEnumMap = {
  VideoPrivacy.public: 1,
  VideoPrivacy.unlisted: 2,
  VideoPrivacy.private: 3,
  VideoPrivacy.internal: 4,
  VideoPrivacy.passwordProtected: 5,
};

VideoDetails _$VideoDetailsFromJson(Map<String, dynamic> json) => VideoDetails(
  id: (json['id'] as num).toInt(),
  uuid: json['uuid'] as String,
  shortUUID: json['shortUUID'] as String,
  name: json['name'] as String,
  category: VideoConstant<int?>.fromJson(
    json['category'] as Map<String, dynamic>,
    (value) => (value as num?)?.toInt(),
  ),
  licence: VideoConstant<int?>.fromJson(
    json['licence'] as Map<String, dynamic>,
    (value) => (value as num?)?.toInt(),
  ),
  language: VideoConstant<String?>.fromJson(
    json['language'] as Map<String, dynamic>,
    (value) => value as String?,
  ),
  privacy: VideoConstant<VideoPrivacy>.fromJson(
    json['privacy'] as Map<String, dynamic>,
    (value) => $enumDecode(_$VideoPrivacyEnumMap, value),
  ),
  nsfw: json['nsfw'] as bool,
  truncatedDescription: json['truncatedDescription'] as String?,
  description: json['description'] as String?,
  isLocal: json['isLocal'] as bool,
  duration: (json['duration'] as num).toInt(),
  aspectRatio: (json['aspectRatio'] as num?)?.toDouble(),
  views: (json['views'] as num).toInt(),
  viewers: (json['viewers'] as num?)?.toInt(),
  likes: (json['likes'] as num).toInt(),
  dislikes: (json['dislikes'] as num).toInt(),
  thumbnailPath: json['thumbnailPath'] as String?,
  previewPath: json['previewPath'] as String?,
  embedPath: json['embedPath'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  publishedAt: DateTime.parse(json['publishedAt'] as String),
  originallyPublishedAt: json['originallyPublishedAt'] == null
      ? null
      : DateTime.parse(json['originallyPublishedAt'] as String),
  isLive: json['isLive'] as bool,
  account: AccountDetails.fromJson(json['account'] as Map<String, dynamic>),
  channel: VideoChannelDetails.fromJson(
    json['channel'] as Map<String, dynamic>,
  ),
  url: Uri.parse(json['url'] as String),
  userHistory: json['userHistory'] == null
      ? null
      : VideoUserHistory.fromJson(json['userHistory'] as Map<String, dynamic>),
  blacklisted: json['blacklisted'] as bool,
  blacklistedReason: json['blacklistedReason'] as String?,
  files: (json['files'] as List<dynamic>)
      .map((e) => VideoFile.fromJson(e as Map<String, dynamic>))
      .toList(),
  streamingPlaylists: (json['streamingPlaylists'] as List<dynamic>)
      .map((e) => VideoStreamingPlaylist.fromJson(e as Map<String, dynamic>))
      .toList(),
  support: json['support'] as String?,
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  commentsEnabled: json['commentsEnabled'] as bool?,
  downloadEnabled: json['downloadEnabled'] as bool,
  waitTranscoding: json['waitTranscoding'] as bool,
  inputFileUpdatedAt: json['inputFileUpdatedAt'] == null
      ? null
      : DateTime.parse(json['inputFileUpdatedAt'] as String),
  state: VideoConstant<VideoState>.fromJson(
    json['state'] as Map<String, dynamic>,
    (value) => $enumDecode(_$VideoStateEnumMap, value),
  ),
  trackerUrls: (json['trackerUrls'] as List<dynamic>)
      .map((e) => Uri.parse(e as String))
      .toList(),
);

Map<String, dynamic> _$VideoDetailsToJson(
  VideoDetails instance,
) => <String, dynamic>{
  'id': instance.id,
  'uuid': instance.uuid,
  'shortUUID': instance.shortUUID,
  'name': instance.name,
  'category': instance.category.toJson((value) => value),
  'licence': instance.licence.toJson((value) => value),
  'language': instance.language.toJson((value) => value),
  'privacy': instance.privacy.toJson((value) => _$VideoPrivacyEnumMap[value]!),
  'nsfw': instance.nsfw,
  'truncatedDescription': instance.truncatedDescription,
  'description': instance.description,
  'isLocal': instance.isLocal,
  'duration': instance.duration,
  'aspectRatio': instance.aspectRatio,
  'views': instance.views,
  'viewers': instance.viewers,
  'likes': instance.likes,
  'dislikes': instance.dislikes,
  'thumbnailPath': instance.thumbnailPath,
  'previewPath': instance.previewPath,
  'embedPath': instance.embedPath,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'publishedAt': instance.publishedAt.toIso8601String(),
  'originallyPublishedAt': instance.originallyPublishedAt?.toIso8601String(),
  'isLive': instance.isLive,
  'account': instance.account,
  'channel': instance.channel,
  'url': instance.url.toString(),
  'userHistory': instance.userHistory,
  'blacklisted': instance.blacklisted,
  'blacklistedReason': instance.blacklistedReason,
  'files': instance.files,
  'streamingPlaylists': instance.streamingPlaylists,
  'support': instance.support,
  'tags': instance.tags,
  'commentsEnabled': instance.commentsEnabled,
  'downloadEnabled': instance.downloadEnabled,
  'waitTranscoding': instance.waitTranscoding,
  'inputFileUpdatedAt': instance.inputFileUpdatedAt?.toIso8601String(),
  'state': instance.state.toJson((value) => _$VideoStateEnumMap[value]!),
  'trackerUrls': instance.trackerUrls.map((e) => e.toString()).toList(),
};

const _$VideoStateEnumMap = {
  VideoState.published: 1,
  VideoState.toTranscode: 2,
  VideoState.toImport: 3,
  VideoState.waitingForLive: 4,
  VideoState.liveEnded: 5,
  VideoState.toMoveToExternalStorage: 6,
  VideoState.transcodingFailed: 7,
  VideoState.toMoveToExternalStorageFailed: 8,
  VideoState.toEdit: 9,
  VideoState.toMoveToFileSystem: 10,
  VideoState.toMoveToFileSystemFailed: 11,
};

VideoStreamingPlaylist _$VideoStreamingPlaylistFromJson(
  Map<String, dynamic> json,
) => VideoStreamingPlaylist(
  id: (json['id'] as num).toInt(),
  type: (json['type'] as num).toInt(),
  playlistUrl: Uri.parse(json['playlistUrl'] as String),
  segmentsSha256Url: Uri.parse(json['segmentsSha256Url'] as String),
  redundancies: json['redundancies'] as List<dynamic>,
  files: (json['files'] as List<dynamic>)
      .map((e) => VideoFile.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VideoStreamingPlaylistToJson(
  VideoStreamingPlaylist instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'playlistUrl': instance.playlistUrl.toString(),
  'segmentsSha256Url': instance.segmentsSha256Url.toString(),
  'redundancies': instance.redundancies,
  'files': instance.files,
};

VideoFile _$VideoFileFromJson(Map<String, dynamic> json) => VideoFile(
  id: (json['id'] as num).toInt(),
  resolution: VideoConstant<int?>.fromJson(
    json['resolution'] as Map<String, dynamic>,
    (value) => (value as num?)?.toInt(),
  ),
  size: (json['size'] as num).toInt(),
  torrentUrl: Uri.parse(json['torrentUrl'] as String),
  torrentDownloadUrl: Uri.parse(json['torrentDownloadUrl'] as String),
  fileUrl: Uri.parse(json['fileUrl'] as String),
  fileDownloadUrl: Uri.parse(json['fileDownloadUrl'] as String),
  fps: (json['fps'] as num).toInt(),
  metadataUrl: json['metadataUrl'] == null
      ? null
      : Uri.parse(json['metadataUrl'] as String),
  magnetUri: json['magnetUri'] == null
      ? null
      : Uri.parse(json['magnetUri'] as String),
  hasAudio: json['hasAudio'] as bool?,
  hasVideo: json['hasVideo'] as bool?,
);

Map<String, dynamic> _$VideoFileToJson(VideoFile instance) => <String, dynamic>{
  'id': instance.id,
  'resolution': instance.resolution.toJson((value) => value),
  'size': instance.size,
  'torrentUrl': instance.torrentUrl.toString(),
  'torrentDownloadUrl': instance.torrentDownloadUrl.toString(),
  'fileUrl': instance.fileUrl.toString(),
  'fileDownloadUrl': instance.fileDownloadUrl.toString(),
  'fps': instance.fps,
  'metadataUrl': instance.metadataUrl?.toString(),
  'magnetUri': instance.magnetUri?.toString(),
  'hasAudio': instance.hasAudio,
  'hasVideo': instance.hasVideo,
};

VideoConstant<T> _$VideoConstantFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => VideoConstant<T>(
  label: json['label'] as String,
  description: json['description'] as String?,
  id: _$nullableGenericFromJson(json['id'], fromJsonT),
);

Map<String, dynamic> _$VideoConstantToJson<T>(
  VideoConstant<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'label': instance.label,
  'description': instance.description,
  'id': _$nullableGenericToJson(instance.id, toJsonT),
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);

VideoUserHistory _$VideoUserHistoryFromJson(Map<String, dynamic> json) =>
    VideoUserHistory(currentTime: (json['currentTime'] as num?)?.toInt());

Map<String, dynamic> _$VideoUserHistoryToJson(VideoUserHistory instance) =>
    <String, dynamic>{'currentTime': instance.currentTime};
