/// Application-wide constants
/// No hardcoded business values - only configuration constants
class AppConstants {
  // App Info
  static const String appName = 'Quran Academy';
  
  // Splash Screen
  static const int splashDurationSeconds = 3;
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String isLoggedInKey = 'is_logged_in';
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String monthYearFormat = 'MMMM yyyy';
  
  // Storage Keys
  static const String studentsKey = 'students';
  static const String sessionsKey = 'sessions';
  static const String usersKey = 'users';
}
