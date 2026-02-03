import 'package:shared_preferences/shared_preferences.dart';

class LocalPref {
  static const String _authToken = 'AUTH_TOKEN';
  static const String _candidateId = 'CANDIDATE_ID';
  static const String _isFirstTime = 'IS_FIRST_LOGIN';
  static const String _userProfile = 'USER_PROFILE';

  static Future<void> saveAuthToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_authToken, token);
  }

  static Future<String?> getAuthToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_authToken);
  }

  static Future<void> saveCandidateId(String id) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_candidateId, id);
  }

  static Future<String?> getCandidateId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_candidateId);
  }

  static Future<void> saveUserProfile(String user) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_userProfile, user);
  }

  static Future<String?> getUserProfile() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_userProfile);
  }

  static Future<void> clearAuthToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userProfile);
    await prefs.remove(_authToken);
    await prefs.remove(_candidateId);
  }

  static Future<void> setFirstOpen(bool value) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_isFirstTime, value);
  }

  static Future<bool?> getFirstTimeStatus() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_isFirstTime);
  }


  // In your local_pref.dart file
static Future<bool> setString(String key, String value) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.setString(key, value);
}

static Future<String?> getString(String key) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(key);
}
}
