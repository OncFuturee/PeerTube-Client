// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  account: AccountDetails.fromJson(json['account'] as Map<String, dynamic>),
  autoPlayNextVideo: json['autoPlayNextVideo'] as bool,
  autoPlayNextVideoPlaylist: json['autoPlayNextVideoPlaylist'] as bool,
  autoPlayVideo: json['autoPlayVideo'] as bool,
  blocked: json['blocked'] as bool,
  blockedReason: json['blockedReason'] as String?,
  createdAt: json['createdAt'] as String,
  email: json['email'] as String,
  pendingEmail: json['pendingEmail'] as String?,
  emailVerified: json['emailVerified'] as bool?,
  id: (json['id'] as num).toInt(),
  pluginAuth: json['pluginAuth'] as String?,
  lastLoginDate: json['lastLoginDate'] as String,
  noInstanceConfigWarningModal: json['noInstanceConfigWarningModal'] as bool,
  noAccountSetupWarningModal: json['noAccountSetupWarningModal'] as bool,
  noWelcomeModal: json['noWelcomeModal'] as bool,
  role: Role.fromJson(json['role'] as Map<String, dynamic>),
  theme: json['theme'] as String,
  username: json['username'] as String,
  videoChannels: (json['videoChannels'] as List<dynamic>)
      .map((e) => VideoChannelDetails.fromJson(e as Map<String, dynamic>))
      .toList(),
  videoQuota: (json['videoQuota'] as num).toInt(),
  videoQuotaDaily: (json['videoQuotaDaily'] as num).toInt(),
  videoLanguages: (json['videoLanguages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  p2pEnabled: json['p2pEnabled'] as bool,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'account': instance.account,
  'autoPlayNextVideo': instance.autoPlayNextVideo,
  'autoPlayNextVideoPlaylist': instance.autoPlayNextVideoPlaylist,
  'autoPlayVideo': instance.autoPlayVideo,
  'blocked': instance.blocked,
  'blockedReason': instance.blockedReason,
  'createdAt': instance.createdAt,
  'email': instance.email,
  'pendingEmail': instance.pendingEmail,
  'emailVerified': instance.emailVerified,
  'id': instance.id,
  'pluginAuth': instance.pluginAuth,
  'lastLoginDate': instance.lastLoginDate,
  'noInstanceConfigWarningModal': instance.noInstanceConfigWarningModal,
  'noAccountSetupWarningModal': instance.noAccountSetupWarningModal,
  'noWelcomeModal': instance.noWelcomeModal,
  'role': instance.role,
  'theme': instance.theme,
  'username': instance.username,
  'videoChannels': instance.videoChannels,
  'videoQuota': instance.videoQuota,
  'videoQuotaDaily': instance.videoQuotaDaily,
  'videoLanguages': instance.videoLanguages,
  'p2pEnabled': instance.p2pEnabled,
};
