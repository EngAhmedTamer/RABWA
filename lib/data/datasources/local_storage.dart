import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/error/exceptions.dart';
import '../../core/constants/app_constants.dart';

/// Local storage service using SharedPreferences
/// Stores data as JSON strings
class LocalStorage {
  static SharedPreferences? _prefs;

  /// Initialize SharedPreferences
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Get SharedPreferences instance
  static SharedPreferences get instance {
    if (_prefs == null) {
      throw DatabaseException('LocalStorage not initialized. Call init() first.');
    }
    return _prefs!;
  }

  /// Save list of students
  static Future<void> saveStudents(List<Map<String, dynamic>> students) async {
    try {
      final json = jsonEncode(students);
      await instance.setString('students', json);
    } catch (e) {
      throw DatabaseException('Failed to save students: ${e.toString()}');
    }
  }

  /// Get list of students
  static Future<List<Map<String, dynamic>>> getStudents() async {
    try {
      final json = instance.getString('students');
      if (json == null) return [];
      final List<dynamic> decoded = jsonDecode(json);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      throw DatabaseException('Failed to get students: ${e.toString()}');
    }
  }

  /// Save list of sessions
  static Future<void> saveSessions(List<Map<String, dynamic>> sessions) async {
    try {
      final json = jsonEncode(sessions);
      await instance.setString('sessions', json);
    } catch (e) {
      throw DatabaseException('Failed to save sessions: ${e.toString()}');
    }
  }

  /// Get list of sessions
  static Future<List<Map<String, dynamic>>> getSessions() async {
    try {
      final json = instance.getString('sessions');
      if (json == null) return [];
      final List<dynamic> decoded = jsonDecode(json);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      throw DatabaseException('Failed to get sessions: ${e.toString()}');
    }
  }

  /// Save list of users
  static Future<void> saveUsers(List<Map<String, dynamic>> users) async {
    try {
      final json = jsonEncode(users);
      await instance.setString('users', json);
    } catch (e) {
      throw DatabaseException('Failed to save users: ${e.toString()}');
    }
  }

  /// Get list of users
  static Future<List<Map<String, dynamic>>> getUsers() async {
    try {
      final json = instance.getString('users');
      if (json == null) return [];
      final List<dynamic> decoded = jsonDecode(json);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      throw DatabaseException('Failed to get users: ${e.toString()}');
    }
  }

  /// Get next ID for a collection
  static Future<int> getNextId(String collectionKey) async {
    try {
      final currentId = instance.getInt('${collectionKey}_next_id') ?? 0;
      final nextId = currentId + 1;
      await instance.setInt('${collectionKey}_next_id', nextId);
      return nextId;
    } catch (e) {
      throw DatabaseException('Failed to get next ID: ${e.toString()}');
    }
  }

  /// Clear all data
  static Future<void> clearAll() async {
    try {
      await instance.clear();
    } catch (e) {
      throw DatabaseException('Failed to clear data: ${e.toString()}');
    }
  }
}

