// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoCommentThread _$VideoCommentThreadFromJson(Map<String, dynamic> json) =>
    VideoCommentThread(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
      text: json['text'] as String,
      threadId: (json['threadId'] as num).toInt(),
      inReplyToCommentId: (json['inReplyToCommentId'] as num?)?.toInt(),
      videoId: (json['videoId'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      account: json['account'] == null
          ? null
          : Account.fromJson(json['account'] as Map<String, dynamic>),
      totalRepliesFromVideoAuthor: (json['totalRepliesFromVideoAuthor'] as num)
          .toInt(),
      totalReplies: (json['totalReplies'] as num).toInt(),
      by: json['by'] as String?,
      isLocal: json['isLocal'] as bool?,
    );

Map<String, dynamic> _$VideoCommentThreadToJson(VideoCommentThread instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'text': instance.text,
      'threadId': instance.threadId,
      'inReplyToCommentId': instance.inReplyToCommentId,
      'videoId': instance.videoId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'account': instance.account,
      'totalRepliesFromVideoAuthor': instance.totalRepliesFromVideoAuthor,
      'totalReplies': instance.totalReplies,
      'by': instance.by,
      'isLocal': instance.isLocal,
    };

VideoCommentThreadTree _$VideoCommentThreadTreeFromJson(
  Map<String, dynamic> json,
) => VideoCommentThreadTree(
  comment: VideoCommentThread.fromJson(json['comment'] as Map<String, dynamic>),
  children: (json['children'] as List<dynamic>)
      .map((e) => VideoCommentThreadTree.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VideoCommentThreadTreeToJson(
  VideoCommentThreadTree instance,
) => <String, dynamic>{
  'comment': instance.comment,
  'children': instance.children,
};
