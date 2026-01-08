// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlatformParams _$PlatformParamsFromJson(Map<String, dynamic> json) =>
    _PlatformParams(
      start: (json['start'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      sort: $enumDecodeNullable(_$PlatformSortCriteriaEnumMap, json['sort']),
      signup: json['signup'] as bool?,
      healthy: json['healthy'] as bool?,
      nsfwPolicy: json['nsfwPolicy'] as String?,
      search: json['search'] as String?,
      categoriesOr: (json['categoriesOr'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      languagesOr: (json['languagesOr'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      liveEnabled: json['liveEnabled'] as bool?,
      minUserQuota: (json['minUserQuota'] as num?)?.toInt(),
      customizations: (json['customizations'] as num?)?.toInt(),
      randomSortSeed: json['randomSortSeed'] as String?,
      filterTag: json['filterTag'] as String?,
    );

Map<String, dynamic> _$PlatformParamsToJson(_PlatformParams instance) =>
    <String, dynamic>{
      'start': ?instance.start,
      'count': ?instance.count,
      'sort': ?_$PlatformSortCriteriaEnumMap[instance.sort],
      'signup': ?instance.signup,
      'healthy': ?instance.healthy,
      'nsfwPolicy': ?instance.nsfwPolicy,
      'search': ?instance.search,
      'categoriesOr': ?instance.categoriesOr,
      'languagesOr': ?instance.languagesOr,
      'liveEnabled': ?instance.liveEnabled,
      'minUserQuota': ?instance.minUserQuota,
      'customizations': ?instance.customizations,
      'randomSortSeed': ?instance.randomSortSeed,
      'filterTag': ?instance.filterTag,
    };

const _$PlatformSortCriteriaEnumMap = {
  PlatformSortCriteria.idAsc: 'id',
  PlatformSortCriteria.idDesc: '-id',
  PlatformSortCriteria.hostAsc: 'host',
  PlatformSortCriteria.hostDesc: '-host',
  PlatformSortCriteria.createdAtAsc: 'createdAt',
  PlatformSortCriteria.createdAtDesc: '-createdAt',
  PlatformSortCriteria.nameAsc: 'name',
  PlatformSortCriteria.nameDesc: '-name',
  PlatformSortCriteria.healthAsc: 'health',
  PlatformSortCriteria.healthDesc: '-health',
  PlatformSortCriteria.totalUsersAsc: 'totalUsers',
  PlatformSortCriteria.totalUsersDesc: '-totalUsers',
  PlatformSortCriteria.totalVideosAsc: 'totalVideos',
  PlatformSortCriteria.totalVideosDesc: '-totalVideos',
  PlatformSortCriteria.totalLocalVideosAsc: 'totalLocalVideos',
  PlatformSortCriteria.totalLocalVideosDesc: '-totalLocalVideos',
  PlatformSortCriteria.totalInstanceFollowersAsc: 'totalInstanceFollowers',
  PlatformSortCriteria.totalInstanceFollowersDesc: '-totalInstanceFollowers',
  PlatformSortCriteria.totalInstanceFollowingAsc: 'totalInstanceFollowing',
  PlatformSortCriteria.totalInstanceFollowingDesc: '-totalInstanceFollowing',
  PlatformSortCriteria.signupAllowedAsc: 'signupAllowed',
  PlatformSortCriteria.signupAllowedDesc: '-signupAllowed',
  PlatformSortCriteria.liveEnabledAsc: 'liveEnabled',
  PlatformSortCriteria.liveEnabledDesc: '-liveEnabled',
  PlatformSortCriteria.versionAsc: 'version',
  PlatformSortCriteria.versionDesc: '-version',
  PlatformSortCriteria.countryAsc: 'country',
  PlatformSortCriteria.countryDesc: '-country',
  PlatformSortCriteria.customizationsAsc: 'customizations',
  PlatformSortCriteria.customizationsDesc: '-customizations',
};
