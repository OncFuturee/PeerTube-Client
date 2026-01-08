// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryParams _$HistoryParamsFromJson(Map<String, dynamic> json) =>
    HistoryParams(
      count: (json['count'] as num?)?.toInt(),
      search: json['search'] as String?,
      start: (json['start'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HistoryParamsToJson(HistoryParams instance) =>
    <String, dynamic>{
      'count': ?instance.count,
      'search': ?instance.search,
      'start': ?instance.start,
    };
