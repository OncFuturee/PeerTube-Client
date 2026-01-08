import 'package:json_annotation/json_annotation.dart';

import 'package:peertube/shared/shared.dart';

part 'joinpeertube_models.g.dart';

@JsonSerializable()
class PlatformImage {
  final int width;
  final String url;

  PlatformImage({required this.width, required this.url});

  factory PlatformImage.fromJson(Map<String, dynamic> json) =>
      _$PlatformImageFromJson(json);

  Map<String, dynamic> toJson() => _$PlatformImageToJson(this);
}

extension PlatformImageExtension on PlatformImage {
  BaseImage get asBaseImage =>
      BaseImage(width: width, path: Uri.parse(url).path);
}

class BasePlatform {
  final String name;
  final String? shortDescription;
  final bool isNSFW;
  final String defaultNSFWPolicy;
  final List<BaseImage> avatars;
  final List<BaseImage> banners;

  BasePlatform({
    required this.name,
    this.shortDescription,
    required this.isNSFW,
    required this.defaultNSFWPolicy,
    required this.avatars,
    required this.banners,
  });

  factory BasePlatform.fromPlatformJPT(PlatformJPT platform) {
    return BasePlatform(
      name: platform.name,
      shortDescription: platform.shortDescription,
      isNSFW: platform.isNSFW ?? false,
      defaultNSFWPolicy: platform.defaultNSFWPolicy ?? '',
      avatars: platform.avatars.map((img) => img.asBaseImage).toList(),
      banners: platform.banners.map((img) => img.asBaseImage).toList(),
    );
  }

  factory BasePlatform.fromConfigInstance(ConfigInstance config) {
    return BasePlatform(
      name: config.name,
      shortDescription: config.shortDescription,
      isNSFW: config.isNSFW,
      defaultNSFWPolicy: config.defaultNSFWPolicy,
      avatars: config.avatars?.map((img) => img.asBaseImage).toList() ?? [],
      banners: config.banners?.map((img) => img.asBaseImage).toList() ?? [],
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PlatformJPT {
  final int id;
  final String host;
  final String name;
  String? shortDescription;
  final String version;
  final List<int> categories;
  final String? defaultNSFWPolicy;
  final bool? isNSFW;
  final List<PlatformImage> avatars;
  final List<PlatformImage> banners;
  final int totalUsers;
  final int totalVideos;
  final int totalLocalVideos;
  final int totalInstanceFollowers;
  final int totalInstanceFollowing;
  // final int totalModerators;
  // final int totalAdmins;
  // final int totalAbusesProcessed;
  // final int totalAbuses;
  String? country;
  final int health;
  final DateTime createdAt;

  PlatformJPT({
    required this.id,
    required this.host,
    required this.name,
    this.shortDescription,
    required this.version,
    required this.categories,
    this.defaultNSFWPolicy,
    required this.isNSFW,
    required this.avatars,
    required this.banners,
    required this.totalUsers,
    required this.totalVideos,
    required this.totalLocalVideos,
    required this.totalInstanceFollowers,
    required this.totalInstanceFollowing,
    // required this.totalModerators,
    // required this.totalAdmins,
    // required this.totalAbusesProcessed,
    // required this.totalAbuses,
    this.country,
    required this.health,
    required this.createdAt,
  });

  factory PlatformJPT.fromJson(Map<String, dynamic> json) =>
      _$PlatformJPTFromJson(json);

  Map<String, dynamic> toJson() => _$PlatformJPTToJson(this);
}
