import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:peertube/features/notification/notification.dart';

part 'notification_params_model.freezed.dart';
part 'notification_params_model.g.dart';

@freezed
abstract class NotificationParams with _$NotificationParams {
  // ignore: invalid_annotation_target
  @JsonSerializable(includeIfNull: false)
  const factory NotificationParams({
    int? start,
    int? count,
    String? sort,
    bool? unread,
    List<UserNotificationType>? typeOneOf,
  }) = _NotificationParams;

  factory NotificationParams.fromJson(Map<String, dynamic> json) =>
      _$NotificationParamsFromJson(json);
}
