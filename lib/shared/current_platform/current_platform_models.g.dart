// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_platform_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlatformAPI _$PlatformAPIFromJson(Map<String, dynamic> json) => PlatformAPI(
  name: json['name'] as String,
  shortDescription: json['shortDescription'] as String,
  description: json['description'] as String,
  terms: json['terms'] as String,
  codeOfConduct: json['codeOfConduct'] as String,
  hardwareInformation: json['hardwareInformation'] as String,
  creationReason: json['creationReason'] as String,
  moderationInformation: json['moderationInformation'] as String,
  administrator: json['administrator'] as String,
  maintenanceLifetime: json['maintenanceLifetime'] as String,
  businessModel: json['businessModel'] as String,
  languages: (json['languages'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  categories: json['categories'] as List<dynamic>,
  banners: (json['banners'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PlatformAPIToJson(PlatformAPI instance) =>
    <String, dynamic>{
      'name': instance.name,
      'shortDescription': instance.shortDescription,
      'description': instance.description,
      'terms': instance.terms,
      'codeOfConduct': instance.codeOfConduct,
      'hardwareInformation': instance.hardwareInformation,
      'creationReason': instance.creationReason,
      'moderationInformation': instance.moderationInformation,
      'administrator': instance.administrator,
      'maintenanceLifetime': instance.maintenanceLifetime,
      'businessModel': instance.businessModel,
      'languages': instance.languages,
      'categories': instance.categories,
      'banners': instance.banners,
      'avatars': instance.avatars,
    };

CurrentPlatformModel _$CurrentPlatformModelFromJson(
  Map<String, dynamic> json,
) => CurrentPlatformModel(
  host: json['host'] as String,
  name: json['name'] as String,
  shortDescription: json['shortDescription'] as String,
  description: json['description'] as String,
  terms: json['terms'] as String,
  codeOfConduct: json['codeOfConduct'] as String,
  hardwareInformation: json['hardwareInformation'] as String,
  creationReason: json['creationReason'] as String,
  moderationInformation: json['moderationInformation'] as String,
  administrator: json['administrator'] as String,
  maintenanceLifetime: json['maintenanceLifetime'] as String,
  businessModel: json['businessModel'] as String,
  languages: (json['languages'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  categories: json['categories'] as List<dynamic>,
  banners: (json['banners'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
  avatars: (json['avatars'] as List<dynamic>)
      .map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CurrentPlatformModelToJson(
  CurrentPlatformModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'shortDescription': instance.shortDescription,
  'description': instance.description,
  'terms': instance.terms,
  'codeOfConduct': instance.codeOfConduct,
  'hardwareInformation': instance.hardwareInformation,
  'creationReason': instance.creationReason,
  'moderationInformation': instance.moderationInformation,
  'administrator': instance.administrator,
  'maintenanceLifetime': instance.maintenanceLifetime,
  'businessModel': instance.businessModel,
  'languages': instance.languages,
  'categories': instance.categories,
  'banners': instance.banners,
  'avatars': instance.avatars,
  'host': instance.host,
};
