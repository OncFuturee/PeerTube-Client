import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel_params_model.freezed.dart';
part 'channel_params_model.g.dart';

@freezed
abstract class ChannelParams with _$ChannelParams {
  // ignore: invalid_annotation_target
  @JsonSerializable(includeIfNull: false)
  const factory ChannelParams({
    int? start,
    int? count,
    ChannelSortCriteria? sort,
  }) = _ChannelParams;

  factory ChannelParams.defaultParams() {
    return ChannelParams(sort: ChannelSortCriteria.createdAtDesc);
  }

  factory ChannelParams.fromJson(Map<String, dynamic> json) =>
      _$ChannelParamsFromJson(json);
}

extension ChannelParamsExtension on ChannelParams {
  bool isDefault() {
    return this == ChannelParams.defaultParams();
  }
}

@JsonEnum(alwaysCreate: true)
enum ChannelSortCriteria {
  @JsonValue('name')
  nameAsc,

  @JsonValue('-name')
  nameDesc,

  @JsonValue('createdAt')
  createdAtAsc,

  @JsonValue('-createdAt')
  createdAtDesc,

  @JsonValue('updatedAt')
  updatedAtAsc,

  @JsonValue('-updatedAt')
  updatedAtDesc,

  // for subscriptions
  @JsonValue('channelUpdatedAt')
  channelUpdatedAtAsc,

  @JsonValue('-channelUpdatedAt')
  channelUpdatedAtDesc,
}
