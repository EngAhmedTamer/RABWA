import 'local_storage.dart';

/// Local database service
/// Wrapper around LocalStorage for backward compatibility
class LocalDatabase {
  /// Initialize database
  static Future<void> get instance async {
    await LocalStorage.init();
  }

  /// Close database (no-op for SharedPreferences)
  static Future<void> close() async {
    // SharedPreferences doesn't need explicit closing
  }
}
