import 'dart:io';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/rating/rating_enum.dart';
import 'package:peertube/shared/shared.dart';

class RatingDatasource {
  final Future<ConnectedAccountSQL> asyncAccount;
  final HttpService httpService;

  RatingDatasource({required this.asyncAccount, required this.httpService});

  Future<Rating?> getRate(String videoUuid) async {
    final account = await asyncAccount;
    final response = await httpService.get(
      path: account.getApiBaseUrl('/users/me/videos/$videoUuid/rating'),
    );

    return Rating.values.cast<Rating?>().firstWhere(
      (e) => e?.name == response.data['rating'],
      orElse: () => null,
    );
  }

  Future<void> rateVideo(String videoUuid, Rating? rating) async {
    final account = await asyncAccount;
    final formData = {'rating': rating?.name ?? 'none'};

    await httpService.put(
      path: account.getApiBaseUrl('/videos/$videoUuid/rate'),
      body: formData,
      expectedStatusCode: HttpStatus.noContent,
    );
  }
}
