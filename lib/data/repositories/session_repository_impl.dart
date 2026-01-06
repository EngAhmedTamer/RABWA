import '../../domain/models/session.dart';
import '../../domain/repositories/session_repository.dart';
import '../datasources/local_storage.dart';
import '../models/session_entity.dart';
import '../../../core/error/exceptions.dart' as error;

/// Implementation of SessionRepository
class SessionRepositoryImpl implements SessionRepository {
  @override
  Future<List<Session>> getAllSessions() async {
    try {
      await LocalStorage.init();
      final jsonList = await LocalStorage.getSessions();
      final entities = jsonList.map((json) => SessionEntity.fromJson(json)).toList();
      return entities.map((e) => e.toDomain()).toList();
    } catch (e) {
      throw error.DatabaseException('Failed to get sessions: ${e.toString()}');
    }
  }

  @override
  Future<List<Session>> getSessionsByStudentId(int studentId) async {
    try {
      final allSessions = await getAllSessions();
      return allSessions.where((s) => s.studentId == studentId).toList();
    } catch (e) {
      throw error.DatabaseException('Failed to get sessions by student ID: ${e.toString()}');
    }
  }

  @override
  Future<List<Session>> getSessionsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final allSessions = await getAllSessions();
      return allSessions.where((session) {
        return session.date.isAfter(start.subtract(const Duration(days: 1))) &&
               session.date.isBefore(end.add(const Duration(days: 1)));
      }).toList();
    } catch (e) {
      throw error.DatabaseException('Failed to get sessions by date range: ${e.toString()}');
    }
  }

  @override
  Future<int> addSession(Session session) async {
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getSessions())
          .map((json) => SessionEntity.fromJson(json))
          .toList();
      
      final newId = await LocalStorage.getNextId('sessions');
      final entity = SessionEntity.fromDomain(session.copyWith(id: newId));
      entities.add(entity);
      
      await _saveAll(entities);
      return entity.id!;
    } catch (e) {
      throw error.DatabaseException('Failed to add session: ${e.toString()}');
    }
  }

  @override
  Future<void> updateSession(Session session) async {
    if (session.id == null) {
      throw error.ValidationException('Session ID is required for update');
    }
    
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getSessions())
          .map((json) => SessionEntity.fromJson(json))
          .toList();
      
      final index = entities.indexWhere((e) => e.id == session.id);
      if (index == -1) {
        throw error.NotFoundException('Session not found');
      }
      
      entities[index] = SessionEntity.fromDomain(session);
      await _saveAll(entities);
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to update session: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteSession(int id) async {
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getSessions())
          .map((json) => SessionEntity.fromJson(json))
          .toList();
      
      entities.removeWhere((e) => e.id == id);
      await _saveAll(entities);
    } catch (e) {
      throw error.DatabaseException('Failed to delete session: ${e.toString()}');
    }
  }

  @override
  Future<double> getTotalHoursByDateRange(DateTime start, DateTime end) async {
    final sessions = await getSessionsByDateRange(start, end);
    return sessions.fold<double>(
      0.0,
      (sum, session) => sum + session.durationHours,
    );
  }

  @override
  Future<int> getSessionCountByDateRange(DateTime start, DateTime end) async {
    final sessions = await getSessionsByDateRange(start, end);
    return sessions.length;
  }

  /// Save all entities
  Future<void> _saveAll(List<SessionEntity> entities) async {
    final jsonList = entities.map((e) => e.toJson()).toList();
    await LocalStorage.saveSessions(jsonList);
  }
}
