import 'package:flutter/material.dart';
import 'package:peertube/shared/shared.dart';

enum VideoResolution {
  auto(0),
  noVideo(0),
  h144p(144),
  h240p(240),
  h360p(360),
  h480p(480),
  h720p(720),
  h1080p(1080),
  h1440p(1440),
  h4k(2160);

  final int value;
  const VideoResolution(this.value);
}

extension VideoResolutionExtension on VideoResolution {
  static VideoResolution fromString(String str) {
    switch (str.toLowerCase()) {
      case 'auto':
      case 'h_auto':
        return VideoResolution.auto;
      case 'no_video':
      case 'novideo':
      case 'h_novideo':
        return VideoResolution.noVideo;
      case '144p':
        return VideoResolution.h144p;
      case '240p':
        return VideoResolution.h240p;
      case '360p':
        return VideoResolution.h360p;
      case '480p':
        return VideoResolution.h480p;
      case '720p':
        return VideoResolution.h720p;
      case '1080p':
        return VideoResolution.h1080p;
      case '1440p':
        return VideoResolution.h1440p;
      case '2160p':
        return VideoResolution.h4k;
      default:
        throw ArgumentError('Unknown resolution string: $str');
    }
  }

  String localizedString(BuildContext context) {
    switch (this) {
      case VideoResolution.auto:
        return t(context)!.auto;
      case VideoResolution.noVideo:
        return t(context)!.audioOnly;
      case VideoResolution.h144p:
        return t(context)!.h144p;
      case VideoResolution.h240p:
        return t(context)!.h240p;
      case VideoResolution.h360p:
        return t(context)!.h360p;
      case VideoResolution.h480p:
        return t(context)!.h480p;
      case VideoResolution.h720p:
        return t(context)!.h720p;
      case VideoResolution.h1080p:
        return t(context)!.h1080p;
      case VideoResolution.h1440p:
        return t(context)!.h1440p;
      case VideoResolution.h4k:
        return t(context)!.h4k;
    }
  }
}
