import '../../models/dashboard_stats.dart';
import '../../repositories/student_repository.dart';
import '../../repositories/session_repository.dart';
import '../../../core/utils/date_utils.dart' as date_utils;

/// Use case to calculate dashboard statistics
/// All calculations happen here, not in UI or ViewModel
class GetDashboardStatsUseCase {
  final StudentRepository studentRepository;
  final SessionRepository sessionRepository;

  GetDashboardStatsUseCase(
    this.studentRepository,
    this.sessionRepository,
  );

  Future<DashboardStats> call() async {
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
    // Revenue = Sum of (session hours * student hourly rate)
    double monthlyRevenue = 0.0;
    for (var session in monthlySessions) {
      final student = students.firstWhere(
        (s) => s.id == session.studentId,
        orElse: () {
          // If student not found, skip this session
          throw Exception('Student not found for session ${session.id}');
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
  }
}

