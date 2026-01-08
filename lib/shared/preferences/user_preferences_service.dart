import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/preferences/user_preferences.dart';

class UserPreferencesService {
  final SharedUtility sharedUtility;
  final Future<User?> asyncUser;

  UserPreferencesService({
    required this.sharedUtility,
    required this.asyncUser,
  });

  Future<List<String>?> get selectedLanguages async {
    final user = await asyncUser;
    if (user == null) {
      return sharedUtility.selectedLanguages;
    } else {
      return user.videoLanguages;
    }
  }
}
