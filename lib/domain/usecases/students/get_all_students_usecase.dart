import '../../models/student.dart';
import '../../repositories/student_repository.dart';

/// Use case to get all students
/// Business logic layer - no UI dependencies
class GetAllStudentsUseCase {
  final StudentRepository repository;

  GetAllStudentsUseCase(this.repository);

  Future<List<Student>> call() async {
    return await repository.getAllStudents();
  }
}

