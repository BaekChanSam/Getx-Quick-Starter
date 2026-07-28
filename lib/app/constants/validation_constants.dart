class ValidationConstants {
  ValidationConstants._();

  // 길이 제한
  static const int nameMinLength = 1;

  // 정규식
  static const String phonePattern = r'^01[016789]\d{7,8}$';

}
