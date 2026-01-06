part of 'splash_cubit.dart';

class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

class SplashInitial extends SplashState {}
class SplashLoading extends SplashState {}

// حالات بعد انتهاء الـ Splash
class SplashCompletedLogin extends SplashState {}
class SplashCompletedMain extends SplashState {}
