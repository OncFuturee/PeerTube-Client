import 'package:json_annotation/json_annotation.dart';

part 'captions_model.g.dart';

@JsonSerializable()
class CaptionsLanguage {
  final String id;
  final String? label;

  CaptionsLanguage({required this.id, this.label});

  factory CaptionsLanguage.fromJson(Map<String, dynamic> json) =>
      _$CaptionsLanguageFromJson(json);
  Map<String, dynamic> toJson() => _$CaptionsLanguageToJson(this);
}

@JsonSerializable()
class Captions {
  final CaptionsLanguage language;

  final bool? automaticallyGenerated;
  final String? captionPath;
  final DateTime updatedAt;

  final String? fileUrl;
  final String? m3u8Url;

  Captions({
    required this.language,
    this.automaticallyGenerated,
    this.captionPath,
    required this.updatedAt,
    this.fileUrl,
    this.m3u8Url,
  });

  factory Captions.fromJson(Map<String, dynamic> json) =>
      _$CaptionsFromJson(json);
  Map<String, dynamic> toJson() => _$CaptionsToJson(this);
}
