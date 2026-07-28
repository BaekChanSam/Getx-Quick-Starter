class ApiConstants {
  ApiConstants._();

  // 타임아웃
  static const Duration connectionTimeout = Duration(seconds: 15);

  // 페이지네이션
  static const int defaultPage = 1;
  static const int defaultLimit = 10;

  // 재시도
  static const int maxRetryAttempts = 3;
}
