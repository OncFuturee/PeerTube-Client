// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joinpeertube_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlatformImage _$PlatformImageFromJson(Map<String, dynamic> json) =>
    PlatformImage(
      width: (json['width'] as num).toInt(),
      url: json['url'] as String,
    );

Map<String, dynamic> _$PlatformImageToJson(PlatformImage instance) =>
    <String, dynamic>{'width': instance.width, 'url': instance.url};

PlatformJPT _$PlatformJPTFromJson(Map<String, dynamic> json) => PlatformJPT(
  id: (json['id'] as num).toInt(),
  host: json['host'] as String,
  name: json['name'] as String,
  shortDescription: json['shortDescription'] as String?,
  version: json['version'] as String,
  categories: (json['categories'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  defaultNSFWPolicy: json['defaultNSFWPolicy'] as String?,
  isNSFW: json['isNSFW'] as bool?,
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => PlatformImage.fromJson(e as Map<String, dynamic>))
      .toList(),
  banners: (json['banners'] as List<dynamic>)
      .map((e) => PlatformImage.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalUsers: (json['totalUsers'] as num).toInt(),
  totalVideos: (json['totalVideos'] as num).toInt(),
  totalLocalVideos: (json['totalLocalVideos'] as num).toInt(),
  totalInstanceFollowers: (json['totalInstanceFollowers'] as num).toInt(),
  totalInstanceFollowing: (json['totalInstanceFollowing'] as num).toInt(),
  country: json['country'] as String?,
  health: (json['health'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PlatformJPTToJson(PlatformJPT instance) =>
    <String, dynamic>{
      'id': instance.id,
      'host': instance.host,
      'name': instance.name,
      'shortDescription': instance.shortDescription,
      'version': instance.version,
      'categories': instance.categories,
      'defaultNSFWPolicy': instance.defaultNSFWPolicy,
      'isNSFW': instance.isNSFW,
      'avatars': instance.avatars.map((e) => e.toJson()).toList(),
      'banners': instance.banners.map((e) => e.toJson()).toList(),
      'totalUsers': instance.totalUsers,
      'totalVideos': instance.totalVideos,
      'totalLocalVideos': instance.totalLocalVideos,
      'totalInstanceFollowers': instance.totalInstanceFollowers,
      'totalInstanceFollowing': instance.totalInstanceFollowing,
      'country': instance.country,
      'health': instance.health,
      'createdAt': instance.createdAt.toIso8601String(),
    };
