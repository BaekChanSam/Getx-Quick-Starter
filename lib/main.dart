import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/constants/app_constants.dart';
import 'app/local_storage/services/user_preferences_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/translations/app_translations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  final userPreferences = Get.put(UserPreferencesStorage(), permanent: true);

  runApp(
    GetMaterialApp(
      title: AppConstants.appName,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      translations: AppTranslations(),
      locale: _initialLocale(userPreferences.languageCode),
      fallbackLocale: const Locale('en', 'US'),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}

// 저장된 언어 코드('ko_KR' 형식)가 있으면 그 언어로, 없으면 기기 언어로 시작한다.
Locale? _initialLocale(String? savedCode) {
  if (savedCode == null) {
    return Get.deviceLocale;
  }
  final parts = savedCode.split('_');
  return parts.length >= 2 ? Locale(parts[0], parts[1]) : Locale(parts.first);
}
