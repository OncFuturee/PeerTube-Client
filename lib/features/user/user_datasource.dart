import 'dart:io';

import 'package:dio/dio.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user_model.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class UserDatasource {
  final Future<ConnectedAccountSQL> asyncAccount;
  final HttpService http;
  final VideoDatasource videoDatasource;

  final myUserPath = '/users/me';

  UserDatasource({
    required this.asyncAccount,
    required this.http,
    required this.videoDatasource,
  });

  Future<User> getMyUser() async {
    final response = await http.get(
      path: (await asyncAccount).getApiBaseUrl(myUserPath),
    );

    return User.fromJson(response.data);
  }

  Future<void> updateMyUser({
    bool? autoPlayNextVideo,
    bool? autoPlayNextVideoPlaylist,
    bool? autoPlayVideo,
    String? currentPassword,
    String? description,
    String? displayName,
    String? displayNSFW,
    String? email,
    bool? noAccountSetupWarningModal,
    bool? noInstanceConfigWarningModal,
    bool? noWelcomeModal,
    bool? p2pEnabled,
    String? password,
    String? theme,
    List<String>? videoLanguages,
    bool? videosHistoryEnabled,
  }) async {
    final body = {
      if (autoPlayNextVideo != null) 'autoPlayNextVideo': autoPlayNextVideo,
      if (autoPlayNextVideoPlaylist != null)
        'autoPlayNextVideoPlaylist': autoPlayNextVideoPlaylist,
      if (autoPlayVideo != null) 'autoPlayVideo': autoPlayVideo,
      if (currentPassword != null) 'currentPassword': currentPassword,
      if (description != null) 'description': description,
      if (displayName != null) 'displayName': displayName,
      if (displayNSFW != null) 'displayNSFW': displayNSFW,
      if (email != null) 'email': email,
      if (noAccountSetupWarningModal != null)
        'noAccountSetupWarningModal': noAccountSetupWarningModal,
      if (noInstanceConfigWarningModal != null)
        'noInstanceConfigWarningModal': noInstanceConfigWarningModal,
      if (noWelcomeModal != null) 'noWelcomeModal': noWelcomeModal,
      if (p2pEnabled != null) 'p2pEnabled': p2pEnabled,
      if (password != null) 'password': password,
      if (theme != null) 'theme': theme,
      if (videoLanguages != null)
        'videoLanguages': videoLanguages.isEmpty ? null : videoLanguages,
      if (videosHistoryEnabled != null)
        'videosHistoryEnabled': videosHistoryEnabled,
    };

    await http.put(
      path: (await asyncAccount).getApiBaseUrl(myUserPath),
      body: body,
      expectedStatusCode: HttpStatus.noContent,
    );
  }

  Future<void> updateAvatar(File avatarFile) async {
    final fileExtension = avatarFile.path.split('.').last;
    await http.post(
      path: (await asyncAccount).getApiBaseUrl('$myUserPath/avatar/pick'),
      body: FormData.fromMap({
        'avatarfile': await MultipartFile.fromFile(
          avatarFile.path,
          filename: 'image.$fileExtension',
          contentType: DioMediaType('image', fileExtension),
        ),
      }),
      expectedStatusCode: HttpStatus.ok,
    );
  }

  Future<void> deleteAvatar() async {
    await http.delete(
      path: (await asyncAccount).getApiBaseUrl('$myUserPath/avatar'),
      expectedStatusCode: HttpStatus.ok,
    );
  }

  Future<List<Video>> fetchMyUserVideos({VideoParams? videoParams}) async =>
      videoDatasource.fetchVideos(
        '$myUserPath/videos',
        commonParams: videoParams,
      );

  Future<Map<String, dynamic>> getMyUserUsedQuota() async {
    final response = await http.get(
      path: (await asyncAccount).getApiBaseUrl('$myUserPath/video-quota-used'),
      expectedStatusCode: HttpStatus.ok,
    );
    return response.data;
  }
}
