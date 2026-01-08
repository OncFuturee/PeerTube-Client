// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Storyboard _$StoryboardFromJson(Map<String, dynamic> json) => Storyboard(
  spriteDuration: (json['spriteDuration'] as num).toInt(),
  spriteHeight: (json['spriteHeight'] as num).toInt(),
  spriteWidth: (json['spriteWidth'] as num).toInt(),
  totalHeight: (json['totalHeight'] as num).toInt(),
  totalWidth: (json['totalWidth'] as num).toInt(),
  storyboardPath: json['storyboardPath'] as String,
);

Map<String, dynamic> _$StoryboardToJson(Storyboard instance) =>
    <String, dynamic>{
      'spriteDuration': instance.spriteDuration,
      'spriteHeight': instance.spriteHeight,
      'spriteWidth': instance.spriteWidth,
      'totalHeight': instance.totalHeight,
      'totalWidth': instance.totalWidth,
      'storyboardPath': instance.storyboardPath,
    };
