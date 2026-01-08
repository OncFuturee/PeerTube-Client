// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaptionsLanguage _$CaptionsLanguageFromJson(Map<String, dynamic> json) =>
    CaptionsLanguage(id: json['id'] as String, label: json['label'] as String?);

Map<String, dynamic> _$CaptionsLanguageToJson(CaptionsLanguage instance) =>
    <String, dynamic>{'id': instance.id, 'label': instance.label};

Captions _$CaptionsFromJson(Map<String, dynamic> json) => Captions(
  language: CaptionsLanguage.fromJson(json['language'] as Map<String, dynamic>),
  automaticallyGenerated: json['automaticallyGenerated'] as bool?,
  captionPath: json['captionPath'] as String?,
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  fileUrl: json['fileUrl'] as String?,
  m3u8Url: json['m3u8Url'] as String?,
);

Map<String, dynamic> _$CaptionsToJson(Captions instance) => <String, dynamic>{
  'language': instance.language,
  'automaticallyGenerated': instance.automaticallyGenerated,
  'captionPath': instance.captionPath,
  'updatedAt': instance.updatedAt.toIso8601String(),
  'fileUrl': instance.fileUrl,
  'm3u8Url': instance.m3u8Url,
};
