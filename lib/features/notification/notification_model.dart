import 'package:json_annotation/json_annotation.dart';

import 'package:peertube/shared/shared.dart';

part 'notification_model.g.dart';

enum UserNotificationType {
  @JsonValue(1)
  newVideoFromSubscription,

  @JsonValue(2)
  newCommentOnMyVideo,

  @JsonValue(3)
  newAbuseForModerators,

  @JsonValue(4)
  blacklistOnMyVideo,

  @JsonValue(5)
  unblacklistOnMyVideo,

  @JsonValue(6)
  myVideoPublished,

  @JsonValue(7)
  myVideoImportSuccess,

  @JsonValue(8)
  myVideoImportError,

  @JsonValue(9)
  newUserRegistration,

  @JsonValue(10)
  newFollow,

  @JsonValue(11)
  commentMention,

  @JsonValue(12)
  videoAutoBlacklistForModerators,

  @JsonValue(13)
  newInstanceFollower,

  @JsonValue(14)
  autoInstanceFollowing,

  @JsonValue(15)
  abuseStateChange,

  @JsonValue(16)
  abuseNewMessage,

  @JsonValue(17)
  newPluginVersion,

  @JsonValue(18)
  newPeertubeVersion,

  @JsonValue(19)
  myVideoStudioEditionFinished,

  @JsonValue(20)
  newUserRegistrationRequest,

  @JsonValue(21)
  newLiveFromSubscription,

  @JsonValue(22)
  myVideoTransciptionGenerated,
}

enum AbuseStateType {
  @JsonValue(1)
  pending,
  @JsonValue(2)
  accepted,
  @JsonValue(3)
  rejected,
}

enum FollowState { following, notFollowing }

enum FollowType { account, channel, instance }

enum PluginType {
  @JsonValue(1)
  plugin,

  @JsonValue(2)
  theme,
}

@JsonSerializable()
class VideoInfo {
  final int id;
  final String uuid;
  final String shortUUID;
  final String name;

  VideoInfo({
    required this.id,
    required this.uuid,
    required this.shortUUID,
    required this.name,
  });

  factory VideoInfo.fromJson(Map<String, dynamic> json) =>
      _$VideoInfoFromJson(json);
  Map<String, dynamic> toJson() => _$VideoInfoToJson(this);
}

@JsonSerializable()
class AvatarInfo implements BaseImage {
  @override
  final int? width;
  @override
  final String path;

  AvatarInfo({this.width, required this.path});

  factory AvatarInfo.fromJson(Map<String, dynamic> json) =>
      _$AvatarInfoFromJson(json);
  Map<String, dynamic> toJson() => _$AvatarInfoToJson(this);
}

@JsonSerializable()
class ActorInfo {
  final int id;
  final String displayName;
  final String name;
  final String host;

  final List<AvatarInfo> avatars;
  final AvatarInfo? avatar;
  ActorInfo({
    required this.id,
    required this.displayName,
    required this.name,
    required this.host,
    required this.avatars,
    required this.avatar,
  });

  factory ActorInfo.fromJson(Map<String, dynamic> json) =>
      _$ActorInfoFromJson(json);
  Map<String, dynamic> toJson() => _$ActorInfoToJson(this);
}

@JsonSerializable()
class UserNotification {
  final int id;
  final UserNotificationType type;
  final bool read;

  final NotificationVideo? video;

  final VideoImportNotification? videoImport;
  final CommentNotification? comment;
  final AbuseNotification? abuse;
  final VideoBlacklistNotification? videoBlacklist;
  final ActorInfo? account;
  final ActorFollowNotification? actorFollow;
  final PluginNotification? plugin;
  final PeertubeNotification? peertube;
  final RegistrationNotification? registration;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserNotification({
    required this.id,
    required this.type,
    required this.read,
    this.video,
    this.videoImport,
    this.comment,
    this.abuse,
    this.videoBlacklist,
    this.account,
    this.actorFollow,
    this.plugin,
    this.peertube,
    this.registration,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserNotification.fromJson(Map<String, dynamic> json) =>
      _$UserNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$UserNotificationToJson(this);
}

@JsonSerializable()
class NotificationVideo extends VideoInfo {
  final ActorInfo channel;

  NotificationVideo({
    required super.id,
    required super.uuid,
    required super.shortUUID,
    required super.name,
    required this.channel,
  });

  factory NotificationVideo.fromJson(Map<String, dynamic> json) =>
      _$NotificationVideoFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$NotificationVideoToJson(this);
}

@JsonSerializable()
class VideoImportNotification {
  final int id;
  final VideoInfo? video;
  final String? torrentName;
  final String? magnetUri;
  final String? targetUrl;

  VideoImportNotification({
    required this.id,
    this.video,
    this.torrentName,
    this.magnetUri,
    this.targetUrl,
  });

  factory VideoImportNotification.fromJson(Map<String, dynamic> json) =>
      _$VideoImportNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$VideoImportNotificationToJson(this);
}

@JsonSerializable()
class CommentNotification {
  final int id;
  final int threadId;
  final ActorInfo account;
  final VideoInfo video;

  CommentNotification({
    required this.id,
    required this.threadId,
    required this.account,
    required this.video,
  });

  factory CommentNotification.fromJson(Map<String, dynamic> json) =>
      _$CommentNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$CommentNotificationToJson(this);
}

@JsonSerializable()
class AbuseNotification {
  final int id;
  final AbuseStateType state;
  final VideoInfo? video;
  final AbuseCommentNotification? comment;
  final ActorInfo? account;

  AbuseNotification({
    required this.id,
    required this.state,
    this.video,
    this.comment,
    this.account,
  });

  factory AbuseNotification.fromJson(Map<String, dynamic> json) =>
      _$AbuseNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$AbuseNotificationToJson(this);
}

@JsonSerializable()
class AbuseCommentNotification {
  final int threadId;
  final VideoInfo video;

  AbuseCommentNotification({required this.threadId, required this.video});

  factory AbuseCommentNotification.fromJson(Map<String, dynamic> json) =>
      _$AbuseCommentNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$AbuseCommentNotificationToJson(this);
}

@JsonSerializable()
class VideoBlacklistNotification {
  final int id;
  final VideoInfo video;

  VideoBlacklistNotification({required this.id, required this.video});

  factory VideoBlacklistNotification.fromJson(Map<String, dynamic> json) =>
      _$VideoBlacklistNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$VideoBlacklistNotificationToJson(this);
}

@JsonSerializable()
class ActorFollowNotification {
  final int id;
  final ActorInfo follower;
  final AbuseStateType state;
  final FollowingInfo following;

  ActorFollowNotification({
    required this.id,
    required this.follower,
    required this.state,
    required this.following,
  });

  factory ActorFollowNotification.fromJson(Map<String, dynamic> json) =>
      _$ActorFollowNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$ActorFollowNotificationToJson(this);
}

@JsonSerializable()
class FollowingInfo {
  final FollowType type;
  final String name;
  final String displayName;
  final String host;

  FollowingInfo({
    required this.type,
    required this.name,
    required this.displayName,
    required this.host,
  });

  factory FollowingInfo.fromJson(Map<String, dynamic> json) =>
      _$FollowingInfoFromJson(json);
  Map<String, dynamic> toJson() => _$FollowingInfoToJson(this);
}

@JsonSerializable()
class PluginNotification {
  final String name;
  final PluginType type;
  final String latestVersion;

  PluginNotification({
    required this.name,
    required this.type,
    required this.latestVersion,
  });

  factory PluginNotification.fromJson(Map<String, dynamic> json) =>
      _$PluginNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$PluginNotificationToJson(this);
}

@JsonSerializable()
class PeertubeNotification {
  final String latestVersion;

  PeertubeNotification({required this.latestVersion});

  factory PeertubeNotification.fromJson(Map<String, dynamic> json) =>
      _$PeertubeNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$PeertubeNotificationToJson(this);
}

@JsonSerializable()
class RegistrationNotification {
  final int id;
  final String username;

  RegistrationNotification({required this.id, required this.username});

  factory RegistrationNotification.fromJson(Map<String, dynamic> json) =>
      _$RegistrationNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$RegistrationNotificationToJson(this);
}
