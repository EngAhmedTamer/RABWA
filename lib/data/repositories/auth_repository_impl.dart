import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local_storage.dart';
import '../models/user_entity.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/exceptions.dart' as error;

/// Implementation of AuthRepository
class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<User?> login(String email, String password) async {
    try {
      await LocalStorage.init();
      final jsonList = await LocalStorage.getUsers();
      final entities = jsonList.map((json) => UserEntity.fromJson(json)).toList();
      
      final entity = entities.firstWhere(
        (e) => e.email == email && e.password == password,
        orElse: () => throw error.AuthException('Invalid credentials'),
      );

      // Save login state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.isLoggedInKey, true);
      await prefs.setInt(AppConstants.userIdKey, entity.id!);
      
      return entity.toDomain();
    } catch (e) {
      if (e is error.AuthException) return null;
      throw error.DatabaseException('Failed to login: ${e.toString()}');
    }
  }

  @override
  Future<User> signup(String name, String email, String password) async {
    try {
      await LocalStorage.init();
      final jsonList = await LocalStorage.getUsers();
      final entities = jsonList.map((json) => UserEntity.fromJson(json)).toList();
      
      // Check if user already exists
      final existing = entities.where((e) => e.email == email).isNotEmpty;
      if (existing) {
        throw error.AuthException('User with this email already exists');
      }

      final newId = await LocalStorage.getNextId('users');
      final entity = UserEntity.fromDomain(
        User(id: newId, name: name, email: email, password: password),
      );
      entities.add(entity);
      
      await _saveAll(entities);

      // Save login state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.isLoggedInKey, true);
      await prefs.setInt(AppConstants.userIdKey, entity.id!);
      
      return entity.toDomain();
    } catch (e) {
      if (e is error.AuthException) rethrow;
      throw error.DatabaseException('Failed to signup: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.isLoggedInKey, false);
      await prefs.remove(AppConstants.userIdKey);
    } catch (e) {
      throw error.DatabaseException('Failed to logout: ${e.toString()}');
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt(AppConstants.userIdKey);
      
      if (userId == null) {
        return null;
      }

      await LocalStorage.init();
      final jsonList = await LocalStorage.getUsers();
      final entities = jsonList.map((json) => UserEntity.fromJson(json)).toList();
      
      try {
        final entity = entities.firstWhere((e) => e.id == userId);
        return entity.toDomain();
      } catch (e) {
        return null;
      }
    } catch (e) {
      throw error.DatabaseException('Failed to get current user: ${e.toString()}');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(AppConstants.isLoggedInKey) ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Save all entities
  Future<void> _saveAll(List<UserEntity> entities) async {
    final jsonList = entities.map((e) => e.toJson()).toList();
    await LocalStorage.saveUsers(jsonList);
  }
}
