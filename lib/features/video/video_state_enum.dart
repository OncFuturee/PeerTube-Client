import 'package:json_annotation/json_annotation.dart';

enum VideoState {
  @JsonValue(1)
  published,
  @JsonValue(2)
  toTranscode,
  @JsonValue(3)
  toImport,
  @JsonValue(4)
  waitingForLive,
  @JsonValue(5)
  liveEnded,
  @JsonValue(6)
  toMoveToExternalStorage,
  @JsonValue(7)
  transcodingFailed,
  @JsonValue(8)
  toMoveToExternalStorageFailed,
  @JsonValue(9)
  toEdit,
  @JsonValue(10)
  toMoveToFileSystem,
  @JsonValue(11)
  toMoveToFileSystemFailed,
}
