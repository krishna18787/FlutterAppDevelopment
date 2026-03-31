import 'package:shared_preferences/shared_preferences.dart';

final class LocalStorageService {
  LocalStorageService._();

  static late SharedPreferences _prefs;
  static bool _isInitialized = false;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _isInitialized = true;
  }

  static bool getBool(String key, {bool defaultValue = false}) {
    if (!_isInitialized) {
      return defaultValue;
    }
    return _prefs.getBool(key) ?? defaultValue;
  }

  static Future<bool> setBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  static String getString(String key, {String defaultValue = ''}) {
    if (!_isInitialized) {
      return defaultValue;
    }
    return _prefs.getString(key) ?? defaultValue;
  }

  static Future<bool> setString(String key, String value) {
    return _prefs.setString(key, value);
  }

  static Future<bool> remove(String key) {
    return _prefs.remove(key);
  }
}

final class StorageKeys {
  const StorageKeys._();

  static const onboardingSeen = 'onboarding_seen';
  static const isLoggedIn = 'is_logged_in';
  static const selectedTab = 'selected_tab';
  static const selectedLocaleCode = 'selected_locale_code';
}
