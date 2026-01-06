import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/models/student.dart';
import '../../../../domain/usecases/students/get_all_students_usecase.dart';
import '../../../../domain/usecases/students/add_student_usecase.dart';
import '../../../../domain/usecases/students/update_student_usecase.dart';
import '../../../../domain/usecases/students/delete_student_usecase.dart';
import '../../../../domain/repositories/student_repository.dart';

part 'students_state.dart';

/// Cubit for Students management
class StudentsCubit extends Cubit<StudentsState> {
  final GetAllStudentsUseCase getAllStudentsUseCase;
  final AddStudentUseCase addStudentUseCase;
  final UpdateStudentUseCase updateStudentUseCase;
  final DeleteStudentUseCase deleteStudentUseCase;
  final StudentRepository studentRepository;

  StudentsCubit({
    required this.getAllStudentsUseCase,
    required this.addStudentUseCase,
    required this.updateStudentUseCase,
    required this.deleteStudentUseCase,
    required this.studentRepository,
  }) : super(StudentsInitial());

  /// Load all students
  Future<void> loadStudents() async {
    emit(StudentsLoading());
    try {
      final students = await getAllStudentsUseCase();
      emit(StudentsLoaded(students: students));
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }

  /// Add new student
  Future<void> addStudent(Student student) async {
    try {
      await addStudentUseCase(student);
      await loadStudents(); // Reload list
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }

  /// Update student
  Future<void> updateStudent(Student student) async {
    try {
      await updateStudentUseCase(student);
      await loadStudents(); // Reload list
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }

  /// Delete student
  Future<void> deleteStudent(int id) async {
    try {
      await deleteStudentUseCase(id);
      await loadStudents(); // Reload list
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }

  /// Suspend student
  Future<void> suspendStudent(int id) async {
    try {
      await studentRepository.suspendStudent(id);
      await loadStudents();
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }

  /// Activate student
  Future<void> activateStudent(int id) async {
    try {
      await studentRepository.activateStudent(id);
      await loadStudents();
    } catch (e) {
      emit(StudentsError(message: e.toString()));
    }
  }
}

