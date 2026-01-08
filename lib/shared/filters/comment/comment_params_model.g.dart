// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentParams _$CommentParamsFromJson(Map<String, dynamic> json) =>
    CommentParams(
      count: (json['count'] as num?)?.toInt(),
      sort: $enumDecodeNullable(_$CommentSortCriteriaEnumMap, json['sort']),
      start: (json['start'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CommentParamsToJson(CommentParams instance) =>
    <String, dynamic>{
      'count': ?instance.count,
      'sort': ?_$CommentSortCriteriaEnumMap[instance.sort],
      'start': ?instance.start,
    };

const _$CommentSortCriteriaEnumMap = {
  CommentSortCriteria.createdAtAsc: 'createdAt',
  CommentSortCriteria.createdAtDesc: '-createdAt',
  CommentSortCriteria.totalRepliesAsc: 'totalReplies',
  CommentSortCriteria.totalRepliesDesc: '-totalReplies',
};
