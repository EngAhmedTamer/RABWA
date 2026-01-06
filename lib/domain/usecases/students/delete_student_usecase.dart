import '../../repositories/student_repository.dart';
import '../../repositories/session_repository.dart';

/// Use case to delete a student
/// Also handles cleanup of related sessions
class DeleteStudentUseCase {
  final StudentRepository studentRepository;
  final SessionRepository sessionRepository;

  DeleteStudentUseCase(this.studentRepository, this.sessionRepository);

  Future<void> call(int studentId) async {
    // Business logic: Delete all sessions for this student first
    final sessions = await sessionRepository.getSessionsByStudentId(studentId);
    for (var session in sessions) {
      if (session.id != null) {
        await sessionRepository.deleteSession(session.id!);
      }
    }
    
    // Then delete the student
    await studentRepository.deleteStudent(studentId);
  }
}

