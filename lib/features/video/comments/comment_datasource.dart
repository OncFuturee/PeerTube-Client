import 'dart:io';

import 'package:peertube/features/video/comments/comment_model.dart';
import 'package:peertube/shared/shared.dart';

class VideoCommentDatasource {
  final NetworkService network;
  final HttpService httpService;

  VideoCommentDatasource({required this.network, required this.httpService});

  Future<List<VideoCommentThread>> fetchThreads(
    String videoUuid, {
    CommentParams? commonParams,
  }) async {
    final CommentParams params = commonParams ?? const CommentParams();
    final Map<String, dynamic> queryParams = params.toJson();

    final path = await network.getApiUrl('/videos/$videoUuid/comment-threads/');
    final response = await httpService.get(
      path: path,
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['data'].map<VideoCommentThread>((json) {
      try {
        return VideoCommentThread.fromJson(json);
      } catch (e) {
        throw Exception('Error parsing video: $e');
      }
    }).toList();
  }

  Future<int> getTotalNotDeletedComments(String videoUuid) async {
    const params = CommentParams(count: 0);
    final Map<String, dynamic> queryParams = params.toJson();

    final path = await network.getApiUrl('/videos/$videoUuid/comment-threads/');
    final response = await httpService.get(
      path: path,
      queryParameters: queryParams,
      expectedStatusCode: HttpStatus.ok,
    );

    return response.data['totalNotDeletedComments'];
  }

  Future<VideoCommentThreadTree> fetchThread(int videoId, int threadId) async {
    final path = await network.getApiUrl(
      '/videos/$videoId/comment-threads/$threadId',
    );

    final response = await httpService.get(
      path: path,
      expectedStatusCode: HttpStatus.ok,
    );

    try {
      return VideoCommentThreadTree.fromJson(response.data);
    } catch (e) {
      throw Exception('Error parsing video comment thread tree: $e');
    }
  }

  Future<VideoCommentThread> createThread({
    required int videoId,
    required String text,
  }) async {
    final path = await network.getApiUrl('/videos/$videoId/comment-threads');
    final body = {'text': text};

    final response = await httpService.post(
      path: path,
      body: body,
      expectedStatusCode: HttpStatus.ok,
    );
    try {
      return VideoCommentThread.fromJson(response.data['comment']);
    } catch (e) {
      throw Exception('Error parsing comment: $e');
    }
  }

  Future<VideoCommentThread> replyToThread({
    required int videoId,
    required int commentId,
    required String text,
  }) async {
    final path = await network.getApiUrl(
      '/videos/$videoId/comments/$commentId',
    );
    final body = {'text': text};

    final response = await httpService.post(
      path: path,
      body: body,
      expectedStatusCode: HttpStatus.ok,
    );

    try {
      return VideoCommentThread.fromJson(response.data['comment']);
    } catch (e) {
      throw Exception('Error parsing comment: $e');
    }
  }

  Future<void> deleteThread({
    required int videoId,
    required int commentId,
  }) async {
    final path = await network.getApiUrl(
      '/videos/$videoId/comments/$commentId',
    );

    await httpService.delete(
      path: path,
      expectedStatusCode: HttpStatus.noContent,
    );
  }
}
