import 'dart:io';

import 'package:peertube/features/user/user_datasource.dart';
import 'package:peertube/features/user/user_model.dart';
import 'package:peertube/shared/config/config_models.dart';
import 'package:peertube/shared/utils/utils.dart';

class UserService {
  final UserDatasource user;
  final Future<ConfigServer?> asyncConfig;

  UserService({required this.user, required this.asyncConfig});

  Future<User> getMyUser() async => user.getMyUser();

  Future<void> updateVideoLanguages(List<String> videoLanguages) async {
    await user.updateMyUser(videoLanguages: videoLanguages);
  }

  Future<void> updateAutoPlayVideo(bool autoPlayVideo) async {
    await user.updateMyUser(autoPlayVideo: autoPlayVideo);
  }

  Future<void> updateAutoPlayNextVideo(bool autoPlayNextVideo) async {
    await user.updateMyUser(autoPlayNextVideo: autoPlayNextVideo);
  }

  Future<void> updateAutoPlayNextVideoPlaylist(
    bool autoPlayNextVideoPlaylist,
  ) async {
    await user.updateMyUser(
      autoPlayNextVideoPlaylist: autoPlayNextVideoPlaylist,
    );
  }

  Future<void> updatePassword(
    String currentPassword,
    String newPassword,
  ) async {
    await user.updateMyUser(
      currentPassword: currentPassword,
      password: newPassword,
    );
  }

  Future<void> updateProfile(String? displayName, String? description) async {
    await user.updateMyUser(displayName: displayName, description: description);
  }

  Future<void> updateEmail({
    required String currentPassword,
    required String email,
  }) async {
    await user.updateMyUser(currentPassword: currentPassword, email: email);
  }

  Future<void> updateAvatar(File image) async {
    final fileSize = await image.length();
    if ((await asyncConfig)!.avatar.file.size.max < fileSize) {
      throw FileTooLargeException();
    }

    await user.updateAvatar(image);
  }

  Future<void> deleteAvatar() async {
    await user.deleteAvatar();
  }
}
