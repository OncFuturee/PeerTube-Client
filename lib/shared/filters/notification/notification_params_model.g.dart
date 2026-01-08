// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationParams _$NotificationParamsFromJson(Map<String, dynamic> json) =>
    _NotificationParams(
      start: (json['start'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      unread: json['unread'] as bool?,
      typeOneOf: (json['typeOneOf'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$UserNotificationTypeEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$NotificationParamsToJson(_NotificationParams instance) =>
    <String, dynamic>{
      'start': ?instance.start,
      'count': ?instance.count,
      'sort': ?instance.sort,
      'unread': ?instance.unread,
      'typeOneOf': ?instance.typeOneOf
          ?.map((e) => _$UserNotificationTypeEnumMap[e]!)
          .toList(),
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
