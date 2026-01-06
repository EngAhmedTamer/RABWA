import '../models/user.dart';

/// Repository interface for Authentication operations
abstract class AuthRepository {
  Future<User?> login(String email, String password);
  Future<User> signup(String name, String email, String password);
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<bool> isLoggedIn();
}

