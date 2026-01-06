import '../../domain/models/monthly_revenue.dart';
import '../../domain/models/session.dart' as domain;
import '../../domain/repositories/revenue_repository.dart';
import '../../domain/repositories/student_repository.dart';
import '../../domain/repositories/session_repository.dart';
import '../../../core/utils/date_utils.dart' as date_utils;
import '../../../core/error/exceptions.dart' as error;

/// Implementation of RevenueRepository
/// Calculates revenue from sessions and student hourly rates
class RevenueRepositoryImpl implements RevenueRepository {
  final StudentRepository studentRepository;
  final SessionRepository sessionRepository;

  RevenueRepositoryImpl(
    this.studentRepository,
    this.sessionRepository,
  );

  @override
  Future<MonthlyRevenue> getMonthlyRevenue(DateTime month) async {
    try {
      final startOfMonth = date_utils.AppDateUtils.getStartOfMonth(month);
      final endOfMonth = date_utils.AppDateUtils.getEndOfMonth(month);

      final sessions = await sessionRepository.getSessionsByDateRange(
        startOfMonth,
        endOfMonth,
      );

      final students = await studentRepository.getAllStudents();

      // Calculate total hours
      final totalHours = sessions.fold<double>(
        0.0,
        (sum, session) => sum + session.durationHours,
      );

      // Calculate total revenue
      double totalRevenue = 0.0;
      for (var session in sessions) {
        final student = students.firstWhere(
          (s) => s.id == session.studentId,
          orElse: () {
            throw error.NotFoundException('Student not found for session ${session.id}');
          },
        );
        totalRevenue += session.durationHours * student.hourlyRate;
      }

      return MonthlyRevenue(
        month: month,
        totalHours: totalHours,
        totalRevenue: totalRevenue,
        sessionCount: sessions.length,
      );
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to get monthly revenue: ${e.toString()}');
    }
  }

  @override
  Future<List<MonthlyRevenue>> getAllMonthlyRevenues() async {
    try {
      // Get all sessions to determine date range
      final allSessions = await sessionRepository.getAllSessions();
      if (allSessions.isEmpty) {
        return [];
      }

      // Group sessions by month
      final Map<String, List<domain.Session>> sessionsByMonth = {};
      for (var session in allSessions) {
        final monthKey = '${session.date.year}-${session.date.month}';
        sessionsByMonth.putIfAbsent(monthKey, () => []).add(session);
      }

      // Calculate revenue for each month
      final List<MonthlyRevenue> revenues = [];
      for (var entry in sessionsByMonth.entries) {
        final parts = entry.key.split('-');
        final month = DateTime(int.parse(parts[0]), int.parse(parts[1]));
        final revenue = await getMonthlyRevenue(month);
        revenues.add(revenue);
      }

      // Sort by month descending
      revenues.sort((a, b) => b.month.compareTo(a.month));

      return revenues;
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to get all monthly revenues: ${e.toString()}');
    }
  }
}

