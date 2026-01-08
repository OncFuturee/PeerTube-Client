import 'dart:io';

import 'package:peertube/features/moderation/predefined_reasons_enum.dart';
import 'package:peertube/shared/shared.dart';

class AbuseDatasource {
  final CurrentPlatformModel currentPlatform;
  final HttpService httpService;

  AbuseDatasource({required this.currentPlatform, required this.httpService});
  Future<int> reportAbuse({
    required String reason,
    int? videoId,
    int? videoStartAt,
    int? videoEndAt,
    int? accountId,
    int? commentId,
    List<PredefinedReasons>? predefinedReasons,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'reason': reason,
        if (predefinedReasons != null)
          'predefinedReasons': predefinedReasons.map((e) => e.name).toList(),
        if (videoId != null)
          'video': {
            'id': videoId,
            if (videoStartAt != null) 'startAt': videoStartAt,
            if (videoEndAt != null) 'endAt': videoEndAt,
          },
        if (commentId != null) 'comment': {'id': commentId},
        if (accountId != null) 'account': {'id': accountId},
      };

      final response = await httpService.post(
        path: currentPlatform.getApiBaseUrl('/abuses'),
        body: body,
      );

      if (response.statusCode == HttpStatus.ok) {
        return response.data['abuse']['id'];
      } else {
        throw Exception(response.data['error']);
      }
    } catch (e) {
      throw Exception('An error has occurred : $e');
    }
  }
}
