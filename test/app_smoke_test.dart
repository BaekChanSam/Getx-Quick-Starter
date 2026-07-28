import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';
import 'package:getx_quick_starter/app/routes/app_pages.dart';
import 'package:getx_quick_starter/app/translations/app_translations.dart';

void main() {
  testWidgets('초기 라우트로 HomeView가 렌더링된다', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('ko', 'KR'),
        fallbackLocale: const Locale('en', 'US'),
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('홈'), findsOneWidget);
    expect(find.text('HomeView가 동작 중입니다'), findsOneWidget);
  });
}
