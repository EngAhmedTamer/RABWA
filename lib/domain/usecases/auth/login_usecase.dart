import '../../models/user.dart';
import '../../repositories/auth_repository.dart';

/// Use case to handle user login
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<User> call(String email, String password) async {
    if (email.isEmpty) {
      throw Exception('Email cannot be empty');
    }
    if (password.isEmpty) {
      throw Exception('Password cannot be empty');
    }

    final user = await repository.login(email, password);
    if (user == null) {
      throw Exception('Invalid email or password');
    }

    return user;
  }
}

