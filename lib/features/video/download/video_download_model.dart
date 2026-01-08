import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/models/models.dart';

typedef DownloadStatus = TransferStatus;

class DownloadEntry {
  int? id;
  final String uuid;
  final String shortUUID;
  final int accountId;
  final String host;
  final DownloadStatus status;
  final String channelName;
  final bool audioOnly;
  final String? errorMessage;
  final DateTime downloadedAt;
  final String videoDownloadedUuid;
  final String name;
  final int views;
  final String thumbnailUrl;
  final String filePath;
  final String? description;
  final bool? isLocal;
  final int duration;
  final double? aspectRatio;
  final int likes;
  final int dislikes;
  final String? previewPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime publishedAt;
  final DateTime? originallyPublishedAt;
  final bool isLive;
  final Uri? url;

  DownloadEntry({
    this.id,
    required this.accountId,
    required this.host,
    this.status = DownloadStatus.notStarted,
    required this.channelName,
    required this.audioOnly,
    this.errorMessage,
    required this.downloadedAt,
    required this.videoDownloadedUuid,
    required this.name,
    required this.views,
    required this.thumbnailUrl,
    required this.filePath,
    this.description,
    required this.uuid,
    required this.shortUUID,
    this.isLocal,
    required this.duration,
    this.aspectRatio,
    required this.likes,
    required this.dislikes,
    this.previewPath,
    required this.createdAt,
    required this.updatedAt,
    required this.publishedAt,
    this.originallyPublishedAt,
    required this.isLive,
    this.url,
  });

  factory DownloadEntry.fromMap(Map<String, dynamic> map) {
    return DownloadEntry(
      id: map['id'] as int?,
      accountId: map['accountId'] as int,
      host: map['host'] as String,
      status: DownloadStatus.values[map['status'] as int],
      channelName: map['channelName'] as String,
      audioOnly: map['audioOnly'] == 1,
      errorMessage: map['errorMessage'] as String?,
      downloadedAt: DateTime.parse(map['downloadedAt'] as String),
      videoDownloadedUuid: map['videoDownloadedUuid'] as String,
      name: map['name'] as String,
      views: map['views'] as int,
      thumbnailUrl: map['thumbnailUrl'] as String,
      filePath: map['filePath'] as String,
      description: map['description'] as String?,
      uuid: map['uuid'] as String,
      shortUUID: map['shortUUID'] as String,
      isLocal: map['isLocal'] == 1,
      duration: map['duration'] as int,
      aspectRatio: map['aspectRatio'] != null
          ? (map['aspectRatio'] as num).toDouble()
          : null,
      likes: map['likes'] as int,
      dislikes: map['dislikes'] as int,
      previewPath: map['previewPath'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      publishedAt: DateTime.parse(map['publishedAt'] as String),
      originallyPublishedAt: map['originallyPublishedAt'] != null
          ? DateTime.parse(map['originallyPublishedAt'] as String)
          : null,
      isLive: map['isLive'] == 1,
      url: map['url'] != null ? Uri.tryParse(map['url'] as String) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'accountId': accountId,
      'host': host,
      'status': status.index,
      'channelName': channelName,
      'audioOnly': audioOnly,
      'errorMessage': errorMessage,
      'downloadedAt': downloadedAt.toIso8601String(),
      'videoDownloadedUuid': videoDownloadedUuid,
      'name': name,
      'views': views,
      'thumbnailUrl': thumbnailUrl,
      'filePath': filePath,
      'description': description,
      'uuid': uuid,
      'shortUUID': shortUUID,
      'isLocal': isLocal,
      'duration': duration,
      'aspectRatio': aspectRatio,
      'likes': likes,
      'dislikes': dislikes,
      'previewPath': previewPath,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'publishedAt': publishedAt.toIso8601String(),
      'originallyPublishedAt': originallyPublishedAt?.toIso8601String(),
      'isLive': isLive ? 1 : 0,
      'url': url?.toString(),
    };
  }

  DownloadEntry copyWith({
    int? id,
    int? accountId,
    String? host,
    DownloadStatus? status,
    String? channelName,
    bool? audioOnly,
    String? errorMessage,
    DateTime? downloadedAt,
    String? videoDownloadedUuid,
    String? name,
    int? views,
    String? thumbnailUrl,
    String? filePath,
    String? description,
    String? uuid,
    String? shortUUID,
    bool? isLocal,
    int? duration,
    double? aspectRatio,
    int? likes,
    int? dislikes,
    String? previewPath,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? publishedAt,
    DateTime? originallyPublishedAt,
    bool? isLive,
    Uri? url,
  }) {
    return DownloadEntry(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      host: host ?? this.host,
      status: status ?? this.status,
      channelName: channelName ?? this.channelName,
      audioOnly: audioOnly ?? this.audioOnly,
      errorMessage: errorMessage ?? this.errorMessage,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      videoDownloadedUuid: videoDownloadedUuid ?? this.videoDownloadedUuid,
      name: name ?? this.name,
      views: views ?? this.views,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      filePath: filePath ?? this.filePath,
      description: description ?? this.description,
      uuid: uuid ?? this.uuid,
      shortUUID: shortUUID ?? this.shortUUID,
      isLocal: isLocal ?? this.isLocal,
      duration: duration ?? this.duration,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      previewPath: previewPath ?? this.previewPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      publishedAt: publishedAt ?? this.publishedAt,
      originallyPublishedAt:
          originallyPublishedAt ?? this.originallyPublishedAt,
      isLive: isLive ?? this.isLive,
      url: url ?? this.url,
    );
  }

  factory DownloadEntry.fromVideo({
    required VideoAbstract video,
    required int accountId,
    required bool audioOnly,
    required DateTime downloadedAt,
    required String videoDownloadedUuid,
    required String filePath,
    DownloadStatus status = DownloadStatus.notStarted,
    String? errorMessage,
    String? channelName,
  }) {
    return DownloadEntry(
      id: null,
      accountId: accountId,
      host: video.account.host,
      status: status,
      channelName: video.channel.name,
      audioOnly: audioOnly,
      errorMessage: errorMessage,
      downloadedAt: downloadedAt,
      videoDownloadedUuid: videoDownloadedUuid,
      name: video.name,
      views: video.views,
      thumbnailUrl: video.previewPath ?? '',
      filePath: filePath,
      description: video.description,
      uuid: video.uuid,
      shortUUID: video.shortUUID,
      isLocal: video.isLocal,
      duration: video.duration,
      aspectRatio: video.aspectRatio,
      likes: video.likes,
      dislikes: video.dislikes,
      previewPath: video.previewPath,
      createdAt: video.createdAt,
      updatedAt: video.updatedAt,
      publishedAt: video.publishedAt,
      originallyPublishedAt: video.originallyPublishedAt,
      isLive: video.isLive,
      url: video.url,
    );
  }
}
