class AppConstants {
  const AppConstants._();

  // App Info
  static const String appName = 'MicroVibe';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'theme_mode';

  // Pagination
  static const int pageSize = 10;
  static const int videoPreloadCount = 3;

  // Video Settings
  static const double videoAspectRatio = 9 / 16;
  static const int videoMaxDuration = 60; // seconds
  static const int videoMinDuration = 3; // seconds
}
