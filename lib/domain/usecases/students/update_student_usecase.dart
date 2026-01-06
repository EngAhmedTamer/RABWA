import '../../models/student.dart';
import '../../repositories/student_repository.dart';

/// Use case to update an existing student
class UpdateStudentUseCase {
  final StudentRepository repository;

  UpdateStudentUseCase(this.repository);

  Future<void> call(Student student) async {
    if (student.id == null) {
      throw Exception('Student ID is required for update');
    }
    if (student.name.isEmpty) {
      throw Exception('Student name cannot be empty');
    }
    if (student.email.isEmpty) {
      throw Exception('Student email cannot be empty');
    }
    if (student.hourlyRate <= 0) {
      throw Exception('Hourly rate must be greater than 0');
    }
    
    await repository.updateStudent(student);
  }
}

