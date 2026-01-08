// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoParams _$VideoParamsFromJson(Map<String, dynamic> json) => _VideoParams(
  autoTagOneOf: (json['autoTagOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  categoryOneOf: (json['categoryOneOf'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  count: (json['count'] as num?)?.toInt(),
  excludeAlreadyWatched: json['excludeAlreadyWatched'] as bool?,
  hasHLSFiles: json['hasHLSFiles'] as bool?,
  hasWebVideoFiles: json['hasWebVideoFiles'] as bool?,
  host: json['host'] as String?,
  include: json['include'],
  isLive: json['isLive'] as bool?,
  isLocal: json['isLocal'] as bool?,
  languageOneOf: (json['languageOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  licenceOneOf: (json['licenceOneOf'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  nsfw: $enumDecodeNullable(_$NsfwFilterEnumMap, json['nsfw']),
  privacyOneOf: (json['privacyOneOf'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  search: json['search'] as String?,
  skipCount: json['skipCount'] as String?,
  sort: $enumDecodeNullable(_$VideoSortCriteriaEnumMap, json['sort']),
  start: (json['start'] as num?)?.toInt(),
  tagsAllOf: (json['tagsAllOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  tagsOneOf: (json['tagsOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$VideoParamsToJson(_VideoParams instance) =>
    <String, dynamic>{
      'autoTagOneOf': ?instance.autoTagOneOf,
      'categoryOneOf': ?instance.categoryOneOf,
      'count': ?instance.count,
      'excludeAlreadyWatched': ?instance.excludeAlreadyWatched,
      'hasHLSFiles': ?instance.hasHLSFiles,
      'hasWebVideoFiles': ?instance.hasWebVideoFiles,
      'host': ?instance.host,
      'include': ?instance.include,
      'isLive': ?instance.isLive,
      'isLocal': ?instance.isLocal,
      'languageOneOf': ?instance.languageOneOf,
      'licenceOneOf': ?instance.licenceOneOf,
      'nsfw': ?_$NsfwFilterEnumMap[instance.nsfw],
      'privacyOneOf': ?instance.privacyOneOf,
      'search': ?instance.search,
      'skipCount': ?instance.skipCount,
      'sort': ?_$VideoSortCriteriaEnumMap[instance.sort],
      'start': ?instance.start,
      'tagsAllOf': ?instance.tagsAllOf,
      'tagsOneOf': ?instance.tagsOneOf,
    };

const _$NsfwFilterEnumMap = {
  NsfwFilter.hide: 'false',
  NsfwFilter.display: 'both',
  NsfwFilter.only: 'true',
};

const _$VideoSortCriteriaEnumMap = {
  VideoSortCriteria.nameAsc: 'name',
  VideoSortCriteria.nameDesc: '-name',
  VideoSortCriteria.durationAsc: 'duration',
  VideoSortCriteria.durationDesc: '-duration',
  VideoSortCriteria.createdAtAsc: 'createdAt',
  VideoSortCriteria.createdAtDesc: '-createdAt',
  VideoSortCriteria.publishedAtAsc: 'publishedAt',
  VideoSortCriteria.publishedAtDesc: '-publishedAt',
  VideoSortCriteria.viewsAsc: 'views',
  VideoSortCriteria.viewsDesc: '-views',
  VideoSortCriteria.likesAsc: 'likes',
  VideoSortCriteria.likesDesc: '-likes',
  VideoSortCriteria.hotAsc: 'hot',
  VideoSortCriteria.hotDesc: '-hot',
  VideoSortCriteria.trendingAsc: 'trending',
  VideoSortCriteria.trendingDesc: '-trending',
  VideoSortCriteria.bestAsc: 'best',
  VideoSortCriteria.bestDesc: '-best',
};
