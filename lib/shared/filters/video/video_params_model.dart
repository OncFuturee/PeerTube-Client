import 'package:flutter/material.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:peertube/shared/filters/nsfw_filter_enum.dart';

part 'video_params_model.freezed.dart';
part 'video_params_model.g.dart';

@freezed
abstract class VideoParams with _$VideoParams {
  // ignore: invalid_annotation_target
  @JsonSerializable(includeIfNull: false)
  const factory VideoParams({
    List<String>? autoTagOneOf,
    List<int>? categoryOneOf,
    int? count,
    bool? excludeAlreadyWatched,
    bool? hasHLSFiles,
    bool? hasWebVideoFiles,
    String? host,
    dynamic include,
    bool? isLive,
    bool? isLocal,
    List<String>? languageOneOf,
    List<int>? licenceOneOf,
    NsfwFilter? nsfw,
    List<int>? privacyOneOf,
    String? search,
    String? skipCount,
    VideoSortCriteria? sort,
    int? start,
    List<String>? tagsAllOf,
    List<String>? tagsOneOf,
  }) = _VideoParams;

  factory VideoParams.defaultParams() {
    return const VideoParams(search: '', nsfw: NsfwFilter.hide);
  }

  factory VideoParams.fromJson(Map<String, dynamic> json) =>
      _$VideoParamsFromJson(json);
}

@JsonEnum(alwaysCreate: true)
enum VideoSortCriteria {
  @JsonValue('name')
  nameAsc,

  @JsonValue('-name')
  nameDesc,

  @JsonValue('duration')
  durationAsc,

  @JsonValue('-duration')
  durationDesc,

  @JsonValue('createdAt')
  createdAtAsc,

  @JsonValue('-createdAt')
  createdAtDesc,

  @JsonValue('publishedAt')
  publishedAtAsc,

  @JsonValue('-publishedAt')
  publishedAtDesc,

  @JsonValue('views')
  viewsAsc,

  @JsonValue('-views')
  viewsDesc,

  @JsonValue('likes')
  likesAsc,

  @JsonValue('-likes')
  likesDesc,

  @JsonValue('hot')
  hotAsc,

  @JsonValue('-hot')
  hotDesc,

  @JsonValue('trending')
  trendingAsc,

  @JsonValue('-trending')
  trendingDesc,

  @JsonValue('best')
  bestAsc,

  @JsonValue('-best')
  bestDesc,
}

String getVideoSortCriteriaString(
  BuildContext context,
  VideoSortCriteria type,
) {
  switch (type) {
    case VideoSortCriteria.nameAsc:
      return 'Name (A-Z)';
    case VideoSortCriteria.nameDesc:
      return 'Name (Z-A)';
    case VideoSortCriteria.durationAsc:
      return 'Shortest Duration';
    case VideoSortCriteria.durationDesc:
      return 'Longest Duration';
    case VideoSortCriteria.createdAtAsc:
      return 'Oldest';
    case VideoSortCriteria.createdAtDesc:
      return 'Newest';
    case VideoSortCriteria.publishedAtAsc:
      return 'Least Recent';
    case VideoSortCriteria.publishedAtDesc:
      return 'Most Recent';
    case VideoSortCriteria.viewsAsc:
      return 'Fewest Views';
    case VideoSortCriteria.viewsDesc:
      return 'Most Views';
    case VideoSortCriteria.likesAsc:
      return 'Fewest Likes';
    case VideoSortCriteria.likesDesc:
      return 'Most Likes';
    case VideoSortCriteria.hotAsc:
      return 'Least hot';
    case VideoSortCriteria.hotDesc:
      return 'Hottest';
    case VideoSortCriteria.trendingAsc:
      return 'Least trendy';
    case VideoSortCriteria.trendingDesc:
      return 'Trendiest';
    case VideoSortCriteria.bestAsc:
      return 'Least best for you';
    case VideoSortCriteria.bestDesc:
      return 'Best for you';
  }
}
