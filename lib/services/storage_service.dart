import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _skinTypeKey   = 'skin_type';
  static const _onboardingKey = 'onboarding_done';
  static const _nameKey       = 'user_name';

  static Future<void> saveSkinType(String type) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_skinTypeKey, type);
  }

  static Future<String> getSkinType() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_skinTypeKey) ?? 'normal';
  }

  static Future<void> saveUserName(String name) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_nameKey, name);
  }

  static Future<String> getUserName() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_nameKey) ?? 'Friend';
  }

  static Future<void> setOnboardingDone() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_onboardingKey, true);
  }

  static Future<bool> isOnboardingDone() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_onboardingKey) ?? false;
  }
}
