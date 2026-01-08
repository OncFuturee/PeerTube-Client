// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_params_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistParams _$PlaylistParamsFromJson(Map<String, dynamic> json) =>
    PlaylistParams(
      count: (json['count'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      start: (json['start'] as num?)?.toInt(),
      search: json['search'] as String?,
      playlistType: $enumDecodeNullable(
        _$PlaylistTypeEnumMap,
        json['playlistType'],
      ),
    );

Map<String, dynamic> _$PlaylistParamsToJson(PlaylistParams instance) =>
    <String, dynamic>{
      'count': ?instance.count,
      'sort': ?instance.sort,
      'start': ?instance.start,
      'search': ?instance.search,
      'playlistType': ?_$PlaylistTypeEnumMap[instance.playlistType],
    };

const _$PlaylistTypeEnumMap = {
  PlaylistType.regular: 1,
  PlaylistType.watchLater: 2,
};
