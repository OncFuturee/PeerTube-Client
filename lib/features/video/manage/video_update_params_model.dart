import 'package:peertube/shared/shared.dart';

class VideoUpdateParams {
  final Optional<int?>? category;
  final int? channelId;
  final int? commentsPolicy;
  final Optional<String?>? description;
  final bool? downloadEnabled;
  final Optional<String?>? language;
  final Optional<int?>? licence;
  final String? name;
  final bool? nsfw;
  final List<int>? nsfwFlags;
  final String? nsfwSummary;
  final DateTime? originallyPublishedAt;
  final int? privacy;
  final Map<String, dynamic>? scheduleUpdate;
  final Optional<String?>? support;
  final List<String>? tags;
  final List<String>? videoPasswords;
  final bool? waitTranscoding;

  VideoUpdateParams({
    this.category,
    this.channelId,
    this.commentsPolicy,
    this.description,
    this.downloadEnabled,
    this.language,
    this.licence,
    this.name,
    this.tags,
    this.scheduleUpdate,
    this.privacy,
    this.support,
    this.nsfw,
    this.nsfwSummary,
    this.nsfwFlags,
    this.originallyPublishedAt,
    this.videoPasswords,
    this.waitTranscoding,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {};

    if (category != null) map['category'] = category!.value;
    if (channelId != null) map['channelId'] = channelId;
    if (commentsPolicy != null) map['commentsPolicy'] = commentsPolicy;
    if (description != null) map['description'] = description!.value;
    if (downloadEnabled != null) map['downloadEnabled'] = downloadEnabled;
    if (language != null) map['language'] = language!.value;
    if (licence != null) map['licence'] = licence!.value;
    if (name != null) map['name'] = name;
    if (nsfw != null) map['nsfw'] = nsfw;
    if (nsfwFlags != null) map['nsfwFlags'] = nsfwFlags;
    if (nsfwSummary != null) map['nsfwSummary'] = nsfwSummary;
    if (originallyPublishedAt != null) {
      map['originallyPublishedAt'] = originallyPublishedAt!.toIso8601String();
    }
    if (privacy != null) map['privacy'] = privacy;
    if (scheduleUpdate != null) map['scheduleUpdate'] = scheduleUpdate;
    if (support != null) map['support'] = support!.value;
    if (tags != null) map['tags'] = tags;
    if (videoPasswords != null) map['videoPasswords'] = videoPasswords;
    if (waitTranscoding != null) map['waitTranscoding'] = waitTranscoding;

    return map;
  }
}
