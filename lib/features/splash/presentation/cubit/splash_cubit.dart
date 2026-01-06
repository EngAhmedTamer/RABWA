import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../domain/repositories/auth_repository.dart';


part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final AuthRepository _authRepository;

  SplashCubit(this._authRepository) : super(SplashInitial());

  /// Start splash timer and then navigate
  Future<void> startSplash() async {
    emit(SplashLoading());
    await Future.delayed(
      Duration(seconds: AppConstants.splashDurationSeconds),
    );

    final isLoggedIn = await _authRepository.isLoggedIn();
    if (isLoggedIn) {
      emit(SplashCompletedMain());
    } else {
      emit(SplashCompletedLogin());
    }
  }
}
