import 'dart:convert';
import 'package:peertube/features/video/chapters/chapters.dart';
import 'package:peertube/features/video/manage/video_update_params_model.dart';
import 'package:peertube/shared/shared.dart';

typedef UploadStatus = TransferStatus;

class VideoUpload {
  final String uploadId;
  final int accountId;
  final String filePath;
  final bool isManageFinished;
  final UploadStatus status;
  final String? thumbnailFilePath;
  final String? videoUuid;
  final Map<String, String?>? captions;
  final List<Chapter>? chapters;
  final DateTime createdAt;
  final String? filename;
  final String name;
  final int channelId;
  final String? description;
  final int? privacy;
  final int? category;
  final int? licence;
  final String? language;
  final bool? waitTranscoding;
  final bool? generateTranscription;
  final String? support;
  final bool? nsfw;
  final String? nsfwSummary;
  final List<int>? nsfwFlags;
  final List<String>? tags;
  final int? commentsPolicy;
  final bool? downloadEnabled;
  final DateTime? originallyPublishedAt;
  final Map<String, dynamic>? scheduleUpdate;
  final List<String>? videoPasswords;

  VideoUpload({
    required this.uploadId,
    required this.accountId,
    required this.filePath,
    required this.isManageFinished,
    this.status = UploadStatus.notStarted,
    this.thumbnailFilePath,
    this.videoUuid,
    this.captions,
    this.chapters,
    required this.createdAt,
    this.filename,
    required this.name,
    required this.channelId,
    this.description,
    this.privacy,
    this.category,
    this.licence,
    this.language,
    this.waitTranscoding,
    this.generateTranscription,
    this.support,
    this.nsfw,
    this.nsfwSummary,
    this.nsfwFlags,
    this.tags,
    this.commentsPolicy,
    this.downloadEnabled,
    this.originallyPublishedAt,
    this.scheduleUpdate,
    this.videoPasswords,
  });

  factory VideoUpload.fromMap(Map<String, dynamic> map) {
    List<Chapter>? chaptersList;
    if (map['chapters'] != null) {
      final chaptersJson = jsonDecode(map['chapters'] as String) as List;
      chaptersList = chaptersJson
          .map((c) => Chapter.fromJson(c as Map<String, dynamic>))
          .toList();
    }

    Map<String, String?>? captionsMap;
    if (map['captions'] != null) {
      final decoded = jsonDecode(map['captions']);
      captionsMap = Map<String, String?>.from(decoded);
    }

    return VideoUpload(
      uploadId: map['uploadId'] as String,
      accountId: map['accountId'] as int,
      filePath: map['filePath'] as String,
      isManageFinished: map['isManageFinished'] == 1,
      status: UploadStatus.values[map['status'] as int],
      thumbnailFilePath: map['thumbnailFilePath'] as String?,
      videoUuid: map['videoUuid'] as String?,
      captions: captionsMap,
      chapters: chaptersList,
      createdAt: DateTime.parse(map['createdAt'] as String),
      filename: map['filename'] as String?,
      name: map['name'] as String,
      channelId: map['channelId'] as int,
      description: map['description'] as String?,
      privacy: map['privacy'] as int?,
      category: map['category'] as int?,
      licence: map['licence'] as int?,
      language: map['language'] as String?,
      waitTranscoding: map['waitTranscoding'] == null
          ? null
          : map['waitTranscoding'] == 1,
      generateTranscription: map['generateTranscription'] == null
          ? null
          : map['generateTranscription'] == 1,
      support: map['support'] as String?,
      nsfw: map['nsfw'] == null ? null : map['nsfw'] == 1,
      nsfwSummary: map['nsfwSummary'] as String?,
      nsfwFlags: map['nsfwFlags'] == null
          ? null
          : List<int>.from(jsonDecode(map['nsfwFlags'])),
      tags: map['tags'] == null
          ? null
          : List<String>.from(jsonDecode(map['tags'])),
      commentsPolicy: map['commentsPolicy'] as int?,
      downloadEnabled: map['downloadEnabled'] == null
          ? null
          : map['downloadEnabled'] == 1,
      originallyPublishedAt: map['originallyPublishedAt'] == null
          ? null
          : DateTime.parse(map['originallyPublishedAt']),
      scheduleUpdate: map['scheduleUpdate'] == null
          ? null
          : jsonDecode(map['scheduleUpdate']),
      videoPasswords: map['videoPasswords'] == null
          ? null
          : List<String>.from(jsonDecode(map['videoPasswords'])),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uploadId': uploadId,
      'accountId': accountId,
      'filePath': filePath,
      'isManageFinished': isManageFinished ? 1 : 0,
      'status': status.index,
      'thumbnailFilePath': thumbnailFilePath,
      'videoUuid': videoUuid,
      'captions': captions != null ? jsonEncode(captions) : null,
      'chapters': chapters != null
          ? jsonEncode(chapters!.map((c) => c.toJson()).toList())
          : null,
      'createdAt': createdAt.toIso8601String(),
      'filename': filename,
      'name': name,
      'channelId': channelId,
      'description': description,
      'privacy': privacy,
      'category': category,
      'licence': licence,
      'language': language,
      'waitTranscoding': waitTranscoding == null
          ? null
          : (waitTranscoding! ? 1 : 0),
      'generateTranscription': generateTranscription == null
          ? null
          : (generateTranscription! ? 1 : 0),
      'support': support,
      'nsfw': nsfw == null ? null : (nsfw! ? 1 : 0),
      'nsfwSummary': nsfwSummary,
      'nsfwFlags': nsfwFlags == null ? null : jsonEncode(nsfwFlags),
      'tags': tags == null ? null : jsonEncode(tags),
      'commentsPolicy': commentsPolicy,
      'downloadEnabled': downloadEnabled == null
          ? null
          : (downloadEnabled! ? 1 : 0),
      'originallyPublishedAt': originallyPublishedAt?.toIso8601String(),
      'scheduleUpdate': scheduleUpdate == null
          ? null
          : jsonEncode(scheduleUpdate),
      'videoPasswords': videoPasswords == null
          ? null
          : jsonEncode(videoPasswords),
    };
  }

  VideoUpdateParams toVideoUpdateParams() {
    return VideoUpdateParams(
      category: category == null ? null : Optional(category),
      channelId: channelId,
      commentsPolicy: commentsPolicy,
      description: description == null ? null : Optional(description),
      downloadEnabled: downloadEnabled,
      language: language == null ? null : Optional(language),
      licence: licence == null ? null : Optional(licence),
      name: name,
      nsfw: nsfw,
      nsfwFlags: nsfwFlags,
      nsfwSummary: nsfwSummary,
      originallyPublishedAt: originallyPublishedAt,
      privacy: privacy,
      scheduleUpdate: scheduleUpdate,
      support: support == null ? null : Optional(support),
      tags: tags,
      videoPasswords: videoPasswords,
      waitTranscoding: waitTranscoding,
    );
  }
}
