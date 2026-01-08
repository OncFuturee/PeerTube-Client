import 'package:json_annotation/json_annotation.dart';

part 'storyboard_model.g.dart';

@JsonSerializable()
class Storyboard {
  final int spriteDuration;
  final int spriteHeight;
  final int spriteWidth;
  final int totalHeight;
  final int totalWidth;
  final String storyboardPath;

  Storyboard({
    required this.spriteDuration,
    required this.spriteHeight,
    required this.spriteWidth,
    required this.totalHeight,
    required this.totalWidth,
    required this.storyboardPath,
  });

  factory Storyboard.fromJson(Map<String, dynamic> json) =>
      _$StoryboardFromJson(json);
  Map<String, dynamic> toJson() => _$StoryboardToJson(this);
}
