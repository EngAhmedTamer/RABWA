import '../../models/student.dart';
import '../../repositories/student_repository.dart';

/// Use case to add a new student
class AddStudentUseCase {
  final StudentRepository repository;

  AddStudentUseCase(this.repository);

  Future<int> call(Student student) async {
    // Business logic: Validate student data
    if (student.name.isEmpty) {
      throw Exception('Student name cannot be empty');
    }
    if (student.email.isEmpty) {
      throw Exception('Student email cannot be empty');
    }
    if (student.hourlyRate <= 0) {
      throw Exception('Hourly rate must be greater than 0');
    }
    
    return await repository.addStudent(student);
  }
}

