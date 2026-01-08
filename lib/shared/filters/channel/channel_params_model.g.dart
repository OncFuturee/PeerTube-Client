// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChannelParams _$ChannelParamsFromJson(Map<String, dynamic> json) =>
    _ChannelParams(
      start: (json['start'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      sort: $enumDecodeNullable(_$ChannelSortCriteriaEnumMap, json['sort']),
    );

Map<String, dynamic> _$ChannelParamsToJson(_ChannelParams instance) =>
    <String, dynamic>{
      'start': ?instance.start,
      'count': ?instance.count,
      'sort': ?_$ChannelSortCriteriaEnumMap[instance.sort],
    };

const _$ChannelSortCriteriaEnumMap = {
  ChannelSortCriteria.nameAsc: 'name',
  ChannelSortCriteria.nameDesc: '-name',
  ChannelSortCriteria.createdAtAsc: 'createdAt',
  ChannelSortCriteria.createdAtDesc: '-createdAt',
  ChannelSortCriteria.updatedAtAsc: 'updatedAt',
  ChannelSortCriteria.updatedAtDesc: '-updatedAt',
  ChannelSortCriteria.channelUpdatedAtAsc: 'channelUpdatedAt',
  ChannelSortCriteria.channelUpdatedAtDesc: '-channelUpdatedAt',
};
