// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoInfo _$VideoInfoFromJson(Map<String, dynamic> json) => VideoInfo(
  id: (json['id'] as num).toInt(),
  uuid: json['uuid'] as String,
  shortUUID: json['shortUUID'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$VideoInfoToJson(VideoInfo instance) => <String, dynamic>{
  'id': instance.id,
  'uuid': instance.uuid,
  'shortUUID': instance.shortUUID,
  'name': instance.name,
};

AvatarInfo _$AvatarInfoFromJson(Map<String, dynamic> json) => AvatarInfo(
  width: (json['width'] as num?)?.toInt(),
  path: json['path'] as String,
);

Map<String, dynamic> _$AvatarInfoToJson(AvatarInfo instance) =>
    <String, dynamic>{'width': instance.width, 'path': instance.path};

ActorInfo _$ActorInfoFromJson(Map<String, dynamic> json) => ActorInfo(
  id: (json['id'] as num).toInt(),
  displayName: json['displayName'] as String,
  name: json['name'] as String,
  host: json['host'] as String,
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => AvatarInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
  avatar: json['avatar'] == null
      ? null
      : AvatarInfo.fromJson(json['avatar'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActorInfoToJson(ActorInfo instance) => <String, dynamic>{
  'id': instance.id,
  'displayName': instance.displayName,
  'name': instance.name,
  'host': instance.host,
  'avatars': instance.avatars,
  'avatar': instance.avatar,
};

UserNotification _$UserNotificationFromJson(
  Map<String, dynamic> json,
) => UserNotification(
  id: (json['id'] as num).toInt(),
  type: $enumDecode(_$UserNotificationTypeEnumMap, json['type']),
  read: json['read'] as bool,
  video: json['video'] == null
      ? null
      : NotificationVideo.fromJson(json['video'] as Map<String, dynamic>),
  videoImport: json['videoImport'] == null
      ? null
      : VideoImportNotification.fromJson(
          json['videoImport'] as Map<String, dynamic>,
        ),
  comment: json['comment'] == null
      ? null
      : CommentNotification.fromJson(json['comment'] as Map<String, dynamic>),
  abuse: json['abuse'] == null
      ? null
      : AbuseNotification.fromJson(json['abuse'] as Map<String, dynamic>),
  videoBlacklist: json['videoBlacklist'] == null
      ? null
      : VideoBlacklistNotification.fromJson(
          json['videoBlacklist'] as Map<String, dynamic>,
        ),
  account: json['account'] == null
      ? null
      : ActorInfo.fromJson(json['account'] as Map<String, dynamic>),
  actorFollow: json['actorFollow'] == null
      ? null
      : ActorFollowNotification.fromJson(
          json['actorFollow'] as Map<String, dynamic>,
        ),
  plugin: json['plugin'] == null
      ? null
      : PluginNotification.fromJson(json['plugin'] as Map<String, dynamic>),
  peertube: json['peertube'] == null
      ? null
      : PeertubeNotification.fromJson(json['peertube'] as Map<String, dynamic>),
  registration: json['registration'] == null
      ? null
      : RegistrationNotification.fromJson(
          json['registration'] as Map<String, dynamic>,
        ),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserNotificationToJson(UserNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$UserNotificationTypeEnumMap[instance.type]!,
      'read': instance.read,
      'video': instance.video,
      'videoImport': instance.videoImport,
      'comment': instance.comment,
      'abuse': instance.abuse,
      'videoBlacklist': instance.videoBlacklist,
      'account': instance.account,
      'actorFollow': instance.actorFollow,
      'plugin': instance.plugin,
      'peertube': instance.peertube,
      'registration': instance.registration,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$UserNotificationTypeEnumMap = {
  UserNotificationType.newVideoFromSubscription: 1,
  UserNotificationType.newCommentOnMyVideo: 2,
  UserNotificationType.newAbuseForModerators: 3,
  UserNotificationType.blacklistOnMyVideo: 4,
  UserNotificationType.unblacklistOnMyVideo: 5,
  UserNotificationType.myVideoPublished: 6,
  UserNotificationType.myVideoImportSuccess: 7,
  UserNotificationType.myVideoImportError: 8,
  UserNotificationType.newUserRegistration: 9,
  UserNotificationType.newFollow: 10,
  UserNotificationType.commentMention: 11,
  UserNotificationType.videoAutoBlacklistForModerators: 12,
  UserNotificationType.newInstanceFollower: 13,
  UserNotificationType.autoInstanceFollowing: 14,
  UserNotificationType.abuseStateChange: 15,
  UserNotificationType.abuseNewMessage: 16,
  UserNotificationType.newPluginVersion: 17,
  UserNotificationType.newPeertubeVersion: 18,
  UserNotificationType.myVideoStudioEditionFinished: 19,
  UserNotificationType.newUserRegistrationRequest: 20,
  UserNotificationType.newLiveFromSubscription: 21,
  UserNotificationType.myVideoTransciptionGenerated: 22,
};

NotificationVideo _$NotificationVideoFromJson(Map<String, dynamic> json) =>
    NotificationVideo(
      id: (json['id'] as num).toInt(),
      uuid: json['uuid'] as String,
      shortUUID: json['shortUUID'] as String,
      name: json['name'] as String,
      channel: ActorInfo.fromJson(json['channel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationVideoToJson(NotificationVideo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'shortUUID': instance.shortUUID,
      'name': instance.name,
      'channel': instance.channel,
    };

VideoImportNotification _$VideoImportNotificationFromJson(
  Map<String, dynamic> json,
) => VideoImportNotification(
  id: (json['id'] as num).toInt(),
  video: json['video'] == null
      ? null
      : VideoInfo.fromJson(json['video'] as Map<String, dynamic>),
  torrentName: json['torrentName'] as String?,
  magnetUri: json['magnetUri'] as String?,
  targetUrl: json['targetUrl'] as String?,
);

Map<String, dynamic> _$VideoImportNotificationToJson(
  VideoImportNotification instance,
) => <String, dynamic>{
  'id': instance.id,
  'video': instance.video,
  'torrentName': instance.torrentName,
  'magnetUri': instance.magnetUri,
  'targetUrl': instance.targetUrl,
};

CommentNotification _$CommentNotificationFromJson(Map<String, dynamic> json) =>
    CommentNotification(
      id: (json['id'] as num).toInt(),
      threadId: (json['threadId'] as num).toInt(),
      account: ActorInfo.fromJson(json['account'] as Map<String, dynamic>),
      video: VideoInfo.fromJson(json['video'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommentNotificationToJson(
  CommentNotification instance,
) => <String, dynamic>{
  'id': instance.id,
  'threadId': instance.threadId,
  'account': instance.account,
  'video': instance.video,
};

AbuseNotification _$AbuseNotificationFromJson(Map<String, dynamic> json) =>
    AbuseNotification(
      id: (json['id'] as num).toInt(),
      state: $enumDecode(_$AbuseStateTypeEnumMap, json['state']),
      video: json['video'] == null
          ? null
          : VideoInfo.fromJson(json['video'] as Map<String, dynamic>),
      comment: json['comment'] == null
          ? null
          : AbuseCommentNotification.fromJson(
              json['comment'] as Map<String, dynamic>,
            ),
      account: json['account'] == null
          ? null
          : ActorInfo.fromJson(json['account'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AbuseNotificationToJson(AbuseNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'state': _$AbuseStateTypeEnumMap[instance.state]!,
      'video': instance.video,
      'comment': instance.comment,
      'account': instance.account,
    };

const _$AbuseStateTypeEnumMap = {
  AbuseStateType.pending: 1,
  AbuseStateType.accepted: 2,
  AbuseStateType.rejected: 3,
};

AbuseCommentNotification _$AbuseCommentNotificationFromJson(
  Map<String, dynamic> json,
) => AbuseCommentNotification(
  threadId: (json['threadId'] as num).toInt(),
  video: VideoInfo.fromJson(json['video'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbuseCommentNotificationToJson(
  AbuseCommentNotification instance,
) => <String, dynamic>{'threadId': instance.threadId, 'video': instance.video};

VideoBlacklistNotification _$VideoBlacklistNotificationFromJson(
  Map<String, dynamic> json,
) => VideoBlacklistNotification(
  id: (json['id'] as num).toInt(),
  video: VideoInfo.fromJson(json['video'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VideoBlacklistNotificationToJson(
  VideoBlacklistNotification instance,
) => <String, dynamic>{'id': instance.id, 'video': instance.video};

ActorFollowNotification _$ActorFollowNotificationFromJson(
  Map<String, dynamic> json,
) => ActorFollowNotification(
  id: (json['id'] as num).toInt(),
  follower: ActorInfo.fromJson(json['follower'] as Map<String, dynamic>),
  state: $enumDecode(_$AbuseStateTypeEnumMap, json['state']),
  following: FollowingInfo.fromJson(json['following'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActorFollowNotificationToJson(
  ActorFollowNotification instance,
) => <String, dynamic>{
  'id': instance.id,
  'follower': instance.follower,
  'state': _$AbuseStateTypeEnumMap[instance.state]!,
  'following': instance.following,
};

FollowingInfo _$FollowingInfoFromJson(Map<String, dynamic> json) =>
    FollowingInfo(
      type: $enumDecode(_$FollowTypeEnumMap, json['type']),
      name: json['name'] as String,
      displayName: json['displayName'] as String,
      host: json['host'] as String,
    );

Map<String, dynamic> _$FollowingInfoToJson(FollowingInfo instance) =>
    <String, dynamic>{
      'type': _$FollowTypeEnumMap[instance.type]!,
      'name': instance.name,
      'displayName': instance.displayName,
      'host': instance.host,
    };

const _$FollowTypeEnumMap = {
  FollowType.account: 'account',
  FollowType.channel: 'channel',
  FollowType.instance: 'instance',
};

PluginNotification _$PluginNotificationFromJson(Map<String, dynamic> json) =>
    PluginNotification(
      name: json['name'] as String,
      type: $enumDecode(_$PluginTypeEnumMap, json['type']),
      latestVersion: json['latestVersion'] as String,
    );

Map<String, dynamic> _$PluginNotificationToJson(PluginNotification instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$PluginTypeEnumMap[instance.type]!,
      'latestVersion': instance.latestVersion,
    };

const _$PluginTypeEnumMap = {PluginType.plugin: 1, PluginType.theme: 2};

PeertubeNotification _$PeertubeNotificationFromJson(
  Map<String, dynamic> json,
) => PeertubeNotification(latestVersion: json['latestVersion'] as String);

Map<String, dynamic> _$PeertubeNotificationToJson(
  PeertubeNotification instance,
) => <String, dynamic>{'latestVersion': instance.latestVersion};

RegistrationNotification _$RegistrationNotificationFromJson(
  Map<String, dynamic> json,
) => RegistrationNotification(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
);

Map<String, dynamic> _$RegistrationNotificationToJson(
  RegistrationNotification instance,
) => <String, dynamic>{'id': instance.id, 'username': instance.username};
