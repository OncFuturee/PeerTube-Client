// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoChannel _$VideoChannelFromJson(Map<String, dynamic> json) => VideoChannel(
  id: (json['id'] as num).toInt(),
  url: json['url'] as String,
  name: json['name'] as String,
  host: json['host'] as String,
  displayName: json['displayName'] as String,
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VideoChannelToJson(VideoChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'name': instance.name,
      'host': instance.host,
      'displayName': instance.displayName,
      'avatars': instance.avatars,
    };

VideoChannelDetails _$VideoChannelDetailsFromJson(Map<String, dynamic> json) =>
    VideoChannelDetails(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
      name: json['name'] as String,
      host: json['host'] as String,
      hostRedundancyAllowed: json['hostRedundancyAllowed'] as bool?,
      followingCount: (json['followingCount'] as num).toInt(),
      followersCount: (json['followersCount'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      displayName: json['displayName'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      avatars: (json['avatars'] as List<dynamic>)
          .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      banners: (json['banners'] as List<dynamic>)
          .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['description'] as String?,
      support: json['support'] as String?,
      isLocal: json['isLocal'] as bool,
      ownerAccount: json['ownerAccount'] == null
          ? null
          : Account.fromJson(json['ownerAccount'] as Map<String, dynamic>),
      videosCount: (json['videosCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VideoChannelDetailsToJson(
  VideoChannelDetails instance,
) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'name': instance.name,
  'host': instance.host,
  'hostRedundancyAllowed': instance.hostRedundancyAllowed,
  'followingCount': instance.followingCount,
  'followersCount': instance.followersCount,
  'createdAt': instance.createdAt.toIso8601String(),
  'displayName': instance.displayName,
  'updatedAt': instance.updatedAt.toIso8601String(),
  'avatars': instance.avatars,
  'banners': instance.banners,
  'description': instance.description,
  'support': instance.support,
  'isLocal': instance.isLocal,
  'ownerAccount': instance.ownerAccount,
  'videosCount': instance.videosCount,
};
