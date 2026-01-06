import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/students/presentation/pages/students_list_page.dart';
import '../../features/students/presentation/pages/student_detail_page.dart';
import '../../features/revenue/presentation/pages/revenue_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/main/presentation/pages/main_page.dart';

/// Centralized routing configuration using GoRouter
/// All routes defined here for scalability
class AppRouter {
  // Route names - single source of truth
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String main = '/main';
  static const String dashboard = '/dashboard';
  static const String students = '/students';
  static const String studentDetail = '/students/:id';
  static const String revenue = '/revenue';
  static const String profile = '/profile';
  
  static GoRouter get router => _router;
  
  static final _router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: signup,
        name: 'signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: main,
        name: 'main',
        builder: (context, state) => const MainPage(),
        routes: [
          GoRoute(
            path: 'dashboard',
            name: 'dashboard',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: 'students',
            name: 'students',
            builder: (context, state) => const StudentsListPage(),
          ),
          GoRoute(
            path: 'students/:id',
            name: 'studentDetail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return StudentDetailPage(studentId: int.parse(id));
            },
          ),
          GoRoute(
            path: 'revenue',
            name: 'revenue',
            builder: (context, state) => const RevenuePage(),
          ),
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}
