import '../../models/user.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/constants/app_constants.dart';

/// Use case to handle user signup
class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<User> call(String name, String email, String password) async {
    if (name.isEmpty || name.length > AppConstants.maxNameLength) {
      throw Exception('Name must be between 1 and ${AppConstants.maxNameLength} characters');
    }
    if (email.isEmpty) {
      throw Exception('Email cannot be empty');
    }
    if (password.length < AppConstants.minPasswordLength) {
      throw Exception('Password must be at least ${AppConstants.minPasswordLength} characters');
    }

    return await repository.signup(name, email, password);
  }
}

