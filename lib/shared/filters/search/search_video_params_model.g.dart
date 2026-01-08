// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_video_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchVideosParams _$SearchVideosParamsFromJson(
  Map<String, dynamic> json,
) => _SearchVideosParams(
  search: json['search'] as String,
  categoryOneOf: (json['categoryOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  isLive: json['isLive'] as bool?,
  tagsOneOf: (json['tagsOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  tagsAllOf: (json['tagsAllOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  licenceOneOf: (json['licenceOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  languageOneOf: (json['languageOneOf'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  nsfw: $enumDecodeNullable(_$NsfwFilterEnumMap, json['nsfw']),
  isLocal: json['isLocal'] as bool?,
  privacy: json['privacy'] as String?,
  uuids: (json['uuids'] as List<dynamic>?)?.map((e) => e as String).toList(),
  hasHLSFiles: json['hasHLSFiles'] as bool?,
  hasWebVideoFiles: json['hasWebVideoFiles'] as bool?,
  skipCount: json['skipCount'] as bool?,
  start: (json['start'] as num?)?.toInt(),
  count: (json['count'] as num?)?.toInt(),
  searchTarget: $enumDecodeNullable(
    _$VideoSearchTargetEnumMap,
    json['searchTarget'],
  ),
  sort: $enumDecodeNullable(_$VideoSearchSortCriteriaEnumMap, json['sort']),
  excludeAlreadyWatched: json['excludeAlreadyWatched'] as bool?,
  host: json['host'] as String?,
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  originallyPublishedStartDate: json['originallyPublishedStartDate'] == null
      ? null
      : DateTime.parse(json['originallyPublishedStartDate'] as String),
  originallyPublishedEndDate: json['originallyPublishedEndDate'] == null
      ? null
      : DateTime.parse(json['originallyPublishedEndDate'] as String),
  durationMin: (json['durationMin'] as num?)?.toInt(),
  durationMax: (json['durationMax'] as num?)?.toInt(),
  filterTag: json['filterTag'] as String?,
  filterTagAdditionalHosts: (json['filterTagAdditionalHosts'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$SearchVideosParamsToJson(_SearchVideosParams instance) =>
    <String, dynamic>{
      'search': instance.search,
      'categoryOneOf': ?instance.categoryOneOf,
      'isLive': ?instance.isLive,
      'tagsOneOf': ?instance.tagsOneOf,
      'tagsAllOf': ?instance.tagsAllOf,
      'licenceOneOf': ?instance.licenceOneOf,
      'languageOneOf': ?instance.languageOneOf,
      'nsfw': ?_$NsfwFilterEnumMap[instance.nsfw],
      'isLocal': ?instance.isLocal,
      'privacy': ?instance.privacy,
      'uuids': ?instance.uuids,
      'hasHLSFiles': ?instance.hasHLSFiles,
      'hasWebVideoFiles': ?instance.hasWebVideoFiles,
      'skipCount': ?instance.skipCount,
      'start': ?instance.start,
      'count': ?instance.count,
      'searchTarget': ?_$VideoSearchTargetEnumMap[instance.searchTarget],
      'sort': ?_$VideoSearchSortCriteriaEnumMap[instance.sort],
      'excludeAlreadyWatched': ?instance.excludeAlreadyWatched,
      'host': ?instance.host,
      'startDate': ?instance.startDate?.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'originallyPublishedStartDate': ?instance.originallyPublishedStartDate
          ?.toIso8601String(),
      'originallyPublishedEndDate': ?instance.originallyPublishedEndDate
          ?.toIso8601String(),
      'durationMin': ?instance.durationMin,
      'durationMax': ?instance.durationMax,
      'filterTag': ?instance.filterTag,
      'filterTagAdditionalHosts': ?instance.filterTagAdditionalHosts,
    };

const _$NsfwFilterEnumMap = {
  NsfwFilter.hide: 'false',
  NsfwFilter.display: 'both',
  NsfwFilter.only: 'true',
};

const _$VideoSearchTargetEnumMap = {
  VideoSearchTarget.local: 'local',
  VideoSearchTarget.searchIndex: 'search-index',
};

const _$VideoSearchSortCriteriaEnumMap = {
  VideoSearchSortCriteria.nameAsc: 'name',
  VideoSearchSortCriteria.nameDesc: '-name',
  VideoSearchSortCriteria.durationAsc: 'duration',
  VideoSearchSortCriteria.durationDesc: '-duration',
  VideoSearchSortCriteria.createdAtAsc: 'createdAt',
  VideoSearchSortCriteria.createdAtDesc: '-createdAt',
  VideoSearchSortCriteria.publishedAtAsc: 'publishedAt',
  VideoSearchSortCriteria.publishedAtDesc: '-publishedAt',
  VideoSearchSortCriteria.viewsAsc: 'views',
  VideoSearchSortCriteria.viewsDesc: '-views',
  VideoSearchSortCriteria.likesAsc: 'likes',
  VideoSearchSortCriteria.likesDesc: '-likes',
  VideoSearchSortCriteria.matchAsc: 'match',
  VideoSearchSortCriteria.matchDesc: '-match',
  VideoSearchSortCriteria.hot: 'hot',
  VideoSearchSortCriteria.hotDesc: '-hot',
};
