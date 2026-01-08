// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
  id: (json['id'] as num).toInt(),
  url: json['url'] as String,
  name: json['name'] as String,
  host: json['host'] as String,
  displayName: json['displayName'] as String,
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AccountToJson(Account instance) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'name': instance.name,
  'host': instance.host,
  'displayName': instance.displayName,
  'avatars': instance.avatars,
};

AccountDetails _$AccountDetailsFromJson(Map<String, dynamic> json) =>
    AccountDetails(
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
      description: json['description'] as String?,
      userId: (json['userId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AccountDetailsToJson(AccountDetails instance) =>
    <String, dynamic>{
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
      'description': instance.description,
      'userId': instance.userId,
    };
