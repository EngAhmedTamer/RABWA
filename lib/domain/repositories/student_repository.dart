import '../models/student.dart';

/// Repository interface for Student operations
/// Domain layer defines contracts, data layer implements them
abstract class StudentRepository {
  Future<List<Student>> getAllStudents();
  Future<Student?> getStudentById(int id);
  Future<int> addStudent(Student student);
  Future<void> updateStudent(Student student);
  Future<void> deleteStudent(int id);
  Future<void> suspendStudent(int id);
  Future<void> activateStudent(int id);
  Future<List<Student>> getStudentsByStatus(SubscriptionStatus status);
}

