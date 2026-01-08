import 'package:json_annotation/json_annotation.dart';

enum NsfwFilter {
  @JsonValue('false')
  hide,
  @JsonValue('both')
  display,
  @JsonValue('true')
  only,
}
