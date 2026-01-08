// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountParams _$AccountParamsFromJson(Map<String, dynamic> json) =>
    AccountParams(
      count: (json['count'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      start: (json['start'] as num?)?.toInt(),
      withStats: json['withStats'] as bool?,
    );

Map<String, dynamic> _$AccountParamsToJson(AccountParams instance) =>
    <String, dynamic>{
      'count': ?instance.count,
      'sort': ?instance.sort,
      'start': ?instance.start,
      'withStats': ?instance.withStats,
    };
