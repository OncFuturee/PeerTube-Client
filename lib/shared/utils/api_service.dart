import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/shared/network/network_providers.dart';

final totalDataProvider = FutureProvider.autoDispose.family<int, String>((
  ref,
  path,
) async {
  final network = ref.watch(networkServiceProvider);
  final httpService = ref.watch(httpServiceProvider);
  final url = await network.getApiUrl(path);
  final response = await httpService.get(
    path: url,
    queryParameters: {'count': 0},
    expectedStatusCode: HttpStatus.ok,
  );
  return response.data['total'];
}, name: 'totalDataProvider');
