import 'package:json_annotation/json_annotation.dart';

enum VideoPrivacy {
  @JsonValue(1)
  public,
  @JsonValue(2)
  unlisted,
  @JsonValue(3)
  private,
  @JsonValue(4)
  internal,
  @JsonValue(5)
  passwordProtected,
}
