import 'package:peertube/shared/actor/actor_image_model.dart';

String? getImagePathForSize(List<BaseImage> images, double targetWidth) {
  final validAvatars = images.where((avatar) => avatar.width != null).toList();
  if (validAvatars.isEmpty) return null;
  validAvatars.sort((a, b) => (a.width ?? 0).compareTo(b.width ?? 0));

  BaseImage? selectedAvatar;
  for (var avatar in validAvatars) {
    if ((avatar.width ?? 0) >= targetWidth) {
      selectedAvatar = avatar;
      break;
    }
  }

  selectedAvatar ??= validAvatars.last;

  return selectedAvatar.path;
}

/// Parameters:
/// - [v1]: First version string to compare (e.g. "1.2.3" or "1.2.3-beta").
/// - [v2]: Second version string to compare.
///
/// Returns:
/// - 1 if [v1] is greater than [v2].
/// - -1 if [v1] is less than [v2].
/// - 0 if [v1] and [v2] are equal in major/minor/patch.
///
/// Examples:
/// ```dart
/// compareVersions('1.2.3', '1.2.2');        // -> 1
/// compareVersions('2.0.0', '2.0.0-alpha');  // -> 0 (suffix ignored)
/// compareVersions('1.0.0', '1.0.1');        // -> -1
/// ```
int compareVersions(String v1, String v2) {
  String clean(String version) => version.split('-').first;

  List<int> parts1 = clean(v1).split('.').map(int.parse).toList();
  List<int> parts2 = clean(v2).split('.').map(int.parse).toList();

  for (int i = 0; i < 3; i++) {
    if (parts1[i] > parts2[i]) return 1;
    if (parts1[i] < parts2[i]) return -1;
  }
  return 0;
}

String humanFileSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
}
