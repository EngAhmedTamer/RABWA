import 'package:get_it/get_it.dart';
import '../data/datasources/local_storage.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/student_repository_impl.dart';
import '../data/repositories/session_repository_impl.dart';
import '../data/repositories/dashboard_repository_impl.dart';
import '../data/repositories/revenue_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/student_repository.dart';
import '../domain/repositories/session_repository.dart';
import '../domain/repositories/dashboard_repository.dart';
import '../domain/repositories/revenue_repository.dart';
import '../domain/usecases/auth/login_usecase.dart';
import '../domain/usecases/auth/signup_usecase.dart';
import '../domain/usecases/students/get_all_students_usecase.dart';
import '../domain/usecases/students/add_student_usecase.dart';
import '../domain/usecases/students/update_student_usecase.dart';
import '../domain/usecases/students/delete_student_usecase.dart';
import '../domain/usecases/dashboard/get_dashboard_stats_usecase.dart';
import '../domain/usecases/revenue/get_monthly_revenue_usecase.dart';

/// Dependency Injection container using GetIt
/// All dependencies registered here following Clean Architecture
final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // Initialize local storage
  await LocalStorage.init();

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(),
  );

  getIt.registerLazySingleton<StudentRepository>(
    () => StudentRepositoryImpl(),
  );

  getIt.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(),
  );

  getIt.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      getIt<StudentRepository>(),
      getIt<SessionRepository>(),
    ),
  );

  getIt.registerLazySingleton<RevenueRepository>(
    () => RevenueRepositoryImpl(
      getIt<StudentRepository>(),
      getIt<SessionRepository>(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SignupUseCase(getIt<AuthRepository>()));

  getIt.registerLazySingleton(
    () => GetAllStudentsUseCase(getIt<StudentRepository>()),
  );
  getIt.registerLazySingleton(
    () => AddStudentUseCase(getIt<StudentRepository>()),
  );
  getIt.registerLazySingleton(
    () => UpdateStudentUseCase(getIt<StudentRepository>()),
  );
  getIt.registerLazySingleton(
    () => DeleteStudentUseCase(
      getIt<StudentRepository>(),
      getIt<SessionRepository>(),
    ),
  );

  getIt.registerLazySingleton(
    () => GetDashboardStatsUseCase(
      getIt<StudentRepository>(),
      getIt<SessionRepository>(),
    ),
  );

  getIt.registerLazySingleton(
    () => GetMonthlyRevenueUseCase(getIt<RevenueRepository>()),
  );
}

