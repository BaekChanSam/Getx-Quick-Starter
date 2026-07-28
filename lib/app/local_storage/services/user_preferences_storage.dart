import 'package:get_storage/get_storage.dart';

class UserPreferencesStorage {
  final GetStorage _storage = GetStorage();

  // 키
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  static const String _keyLanguageCode = 'language_code';

  // 온보딩
  bool get isOnboardingCompleted =>
      _storage.read<bool>(_keyOnboardingCompleted) ?? false;

  Future<void> setOnboardingCompleted(bool value) async =>
      _storage.write(_keyOnboardingCompleted, value);

  // 언어
  String? get languageCode => _storage.read<String>(_keyLanguageCode);

  Future<void> setLanguageCode(String code) async =>
      _storage.write(_keyLanguageCode, code);

  // 전체 삭제
  Future<void> clearAll() async => _storage.erase();
}
