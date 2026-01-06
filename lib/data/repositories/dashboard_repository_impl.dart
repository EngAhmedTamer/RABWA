import '../../domain/models/dashboard_stats.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/repositories/student_repository.dart';
import '../../domain/repositories/session_repository.dart';
import '../../../core/utils/date_utils.dart' as date_utils;
import '../../../core/error/exceptions.dart' as error;

/// Implementation of DashboardRepository
/// Calculates dashboard statistics from repositories
class DashboardRepositoryImpl implements DashboardRepository {
  final StudentRepository studentRepository;
  final SessionRepository sessionRepository;

  DashboardRepositoryImpl(
    this.studentRepository,
    this.sessionRepository,
  );

  @override
  Future<DashboardStats> getDashboardStats() async {
    try {
      final now = DateTime.now();
      final startOfMonth = date_utils.AppDateUtils.getStartOfMonth(now);
      final endOfMonth = date_utils.AppDateUtils.getEndOfMonth(now);

      // Get all students
      final students = await studentRepository.getAllStudents();

      // Calculate expired subscriptions
      final expiredCount = students.where((student) {
        if (student.isSuspended) return false;
        if (student.subscriptionExpiryDate == null) return false;
        return date_utils.AppDateUtils.isExpired(student.subscriptionExpiryDate);
      }).length;

      // Calculate suspended students
      final suspendedCount = students.where((s) => s.isSuspended).length;

      // Get monthly sessions
      final monthlySessions = await sessionRepository.getSessionsByDateRange(
        startOfMonth,
        endOfMonth,
      );

      // Calculate monthly hours
      final monthlyHours = monthlySessions.fold<double>(
        0.0,
        (sum, session) => sum + session.durationHours,
      );

      // Calculate monthly revenue
      double monthlyRevenue = 0.0;
      for (var session in monthlySessions) {
        final student = students.firstWhere(
          (s) => s.id == session.studentId,
          orElse: () {
            throw error.NotFoundException('Student not found for session ${session.id}');
          },
        );
        monthlyRevenue += session.durationHours * student.hourlyRate;
      }

      return DashboardStats(
        totalStudents: students.length,
        monthlySessionsCount: monthlySessions.length,
        monthlyHours: monthlyHours,
        monthlyRevenue: monthlyRevenue,
        expiredSubscriptionsCount: expiredCount,
        suspendedStudentsCount: suspendedCount,
      );
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to get dashboard stats: ${e.toString()}');
    }
  }
}

