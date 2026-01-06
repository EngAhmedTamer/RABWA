import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'di/injection_container.dart';
import 'domain/repositories/auth_repository.dart';
import 'features/splash/presentation/cubit/splash_cubit.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'features/students/presentation/cubit/students_cubit.dart';
import 'features/revenue/presentation/cubit/revenue_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await setupDependencyInjection();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SplashCubit(getIt<AuthRepository>()),
        ),

        BlocProvider(
          create: (_) => AuthCubit(
            loginUseCase: getIt(),
            signupUseCase: getIt(),
          ),
        ),
        BlocProvider(
          create: (_) => DashboardCubit(
            getDashboardStatsUseCase: getIt(),
          ),
        ),
        BlocProvider(
          create: (_) => StudentsCubit(
            getAllStudentsUseCase: getIt(),
            addStudentUseCase: getIt(),
            updateStudentUseCase: getIt(),
            deleteStudentUseCase: getIt(),
            studentRepository: getIt(),
          ),
        ),
        BlocProvider(
          create: (_) => RevenueCubit(
            getMonthlyRevenueUseCase: getIt(),
            revenueRepository: getIt(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Quran Academy',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Automatically switch based on system theme
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
