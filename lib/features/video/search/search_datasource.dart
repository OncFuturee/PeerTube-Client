import 'dart:io';

import 'package:peertube/features/video/video_model.dart';
import 'package:peertube/shared/shared.dart';

class SearchDatasource {
  final HttpService httpService;

  SearchDatasource({required this.httpService});

  Future<List<Video>> searchVideos({
    required String path,
    required SearchVideosParams params,
  }) async {
    final queryParams = params.toJson();
    final nonNullNonEmptyQueryParams = Map.fromEntries(
      queryParams.entries.where((entry) {
        final value = entry.value;
        return value != null && value.toString().isNotEmpty;
      }),
    );
    final response = await httpService.get(
      path: path,
      queryParameters: nonNullNonEmptyQueryParams,
    );
    if (response.statusCode == HttpStatus.ok) {
      return response.data['data'].map<Video>((json) {
        try {
          return Video.fromJson(json);
        } catch (e) {
          throw Exception('Error parsing video: $e');
        }
      }).toList();
    } else {
      throw Exception(response.data['error']);
    }
  }
}
