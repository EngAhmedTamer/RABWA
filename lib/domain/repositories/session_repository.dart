import '../models/session.dart';

/// Repository interface for Session operations
abstract class SessionRepository {
  Future<List<Session>> getAllSessions();
  Future<List<Session>> getSessionsByStudentId(int studentId);
  Future<List<Session>> getSessionsByDateRange(DateTime start, DateTime end);
  Future<int> addSession(Session session);
  Future<void> updateSession(Session session);
  Future<void> deleteSession(int id);
  Future<double> getTotalHoursByDateRange(DateTime start, DateTime end);
  Future<int> getSessionCountByDateRange(DateTime start, DateTime end);
}

