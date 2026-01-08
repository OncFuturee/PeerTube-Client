import 'package:json_annotation/json_annotation.dart';

part 'actor_image_model.g.dart';

class BaseImage {
  final int? width;
  final String path;

  BaseImage({this.width, required this.path});
}

@JsonSerializable()
class ActorImage implements BaseImage {
  @override
  final int? width;
  @override
  final String path;
  final String? url;
  final DateTime createdAt;
  final DateTime updatedAt;

  ActorImage({
    required this.width,
    required this.path,
    this.url,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ActorImage.fromJson(Map<String, dynamic> json) =>
      _$ActorImageFromJson(json);
  Map<String, dynamic> toJson() => _$ActorImageToJson(this);
}

extension ActorImageExtension on ActorImage {
  BaseImage get asBaseImage => BaseImage(width: width ?? 0, path: path);
}
