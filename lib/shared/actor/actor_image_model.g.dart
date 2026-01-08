// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'actor_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActorImage _$ActorImageFromJson(Map<String, dynamic> json) => ActorImage(
  width: (json['width'] as num?)?.toInt(),
  path: json['path'] as String,
  url: json['url'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ActorImageToJson(ActorImage instance) =>
    <String, dynamic>{
      'width': instance.width,
      'path': instance.path,
      'url': instance.url,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
