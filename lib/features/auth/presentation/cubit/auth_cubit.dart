import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/usecases/auth/login_usecase.dart';
import '../../../../domain/usecases/auth/signup_usecase.dart';
import '../../../../domain/models/user.dart';

part 'auth_state.dart';

/// Cubit for Authentication
/// Handles login and signup logic
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.signupUseCase,
  }) : super(AuthInitial());

  /// Login user
  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await loginUseCase(email, password);
      emit(AuthSuccess(user: user));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /// Signup user
  Future<void> signup(String name, String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await signupUseCase(name, email, password);
      emit(AuthSuccess(user: user));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /// Reset state
  void reset() {
    emit(AuthInitial());
  }
}

