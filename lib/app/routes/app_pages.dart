// 라우트 상수는 get_cli 관례(대문자)를 따른다.
// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';

import '../features/home/bindings/home_binding.dart';
import '../features/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
