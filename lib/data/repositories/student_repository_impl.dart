import '../../domain/models/student.dart';
import '../../domain/repositories/student_repository.dart';
import '../datasources/local_storage.dart';
import '../models/student_entity.dart';
import '../../../core/utils/date_utils.dart' as date_utils;
import '../../../core/error/exceptions.dart' as error;

/// Implementation of StudentRepository
/// Handles data persistence using SharedPreferences
class StudentRepositoryImpl implements StudentRepository {
  @override
  Future<List<Student>> getAllStudents() async {
    try {
      await LocalStorage.init();
      final jsonList = await LocalStorage.getStudents();
      final entities = jsonList.map((json) => StudentEntity.fromJson(json)).toList();
      
      // Update subscription status based on expiry date
      bool needsUpdate = false;
      final updatedEntities = <StudentEntity>[];
      for (var entity in entities) {
        if (!entity.isSuspended && 
            entity.subscriptionExpiryDate != null) {
          final expiryDate = DateTime.parse(entity.subscriptionExpiryDate!);
          if (date_utils.AppDateUtils.isExpired(expiryDate)) {
            updatedEntities.add(StudentEntity(
              id: entity.id,
              name: entity.name,
              email: entity.email,
              hourlyRate: entity.hourlyRate,
              subscriptionStatus: 'expired',
              subscriptionExpiryDate: entity.subscriptionExpiryDate,
              isSuspended: entity.isSuspended,
              createdAt: entity.createdAt,
            ));
            needsUpdate = true;
          } else {
            updatedEntities.add(entity);
          }
        } else {
          updatedEntities.add(entity);
        }
      }
      
      if (needsUpdate) {
        await _saveAll(updatedEntities);
        return updatedEntities.map((e) => e.toDomain()).toList();
      }
      
      return entities.map((e) => e.toDomain()).toList();
    } catch (e) {
      throw error.DatabaseException('Failed to get students: ${e.toString()}');
    }
  }

  @override
  Future<Student?> getStudentById(int id) async {
    try {
      final students = await getAllStudents();
      try {
        return students.firstWhere((s) => s.id == id);
      } catch (e) {
        return null;
      }
    } catch (e) {
      throw error.DatabaseException('Failed to get student: ${e.toString()}');
    }
  }

  @override
  Future<int> addStudent(Student student) async {
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getStudents())
          .map((json) => StudentEntity.fromJson(json))
          .toList();
      
      final newId = await LocalStorage.getNextId('students');
      final entity = StudentEntity.fromDomain(student.copyWith(id: newId));
      entities.add(entity);
      
      await _saveAll(entities);
      return entity.id!;
    } catch (e) {
      throw error.DatabaseException('Failed to add student: ${e.toString()}');
    }
  }

  @override
  Future<void> updateStudent(Student student) async {
    if (student.id == null) {
      throw error.ValidationException('Student ID is required for update');
    }
    
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getStudents())
          .map((json) => StudentEntity.fromJson(json))
          .toList();
      
      final index = entities.indexWhere((e) => e.id == student.id);
      if (index == -1) {
        throw error.NotFoundException('Student not found');
      }
      
      entities[index] = StudentEntity.fromDomain(student);
      await _saveAll(entities);
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to update student: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteStudent(int id) async {
    try {
      await LocalStorage.init();
      final entities = (await LocalStorage.getStudents())
          .map((json) => StudentEntity.fromJson(json))
          .toList();
      
      entities.removeWhere((e) => e.id == id);
      await _saveAll(entities);
    } catch (e) {
      throw error.DatabaseException('Failed to delete student: ${e.toString()}');
    }
  }

  @override
  Future<void> suspendStudent(int id) async {
    try {
      final student = await getStudentById(id);
      if (student == null) {
        throw error.NotFoundException('Student not found');
      }
      
      await updateStudent(student.copyWith(
        isSuspended: true,
        subscriptionStatus: SubscriptionStatus.suspended,
      ));
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to suspend student: ${e.toString()}');
    }
  }

  @override
  Future<void> activateStudent(int id) async {
    try {
      final student = await getStudentById(id);
      if (student == null) {
        throw error.NotFoundException('Student not found');
      }
      
      SubscriptionStatus newStatus = SubscriptionStatus.active;
      if (student.subscriptionExpiryDate != null &&
          date_utils.AppDateUtils.isExpired(student.subscriptionExpiryDate)) {
        newStatus = SubscriptionStatus.expired;
      }
      
      await updateStudent(student.copyWith(
        isSuspended: false,
        subscriptionStatus: newStatus,
      ));
    } catch (e) {
      if (e is error.AppException) rethrow;
      throw error.DatabaseException('Failed to activate student: ${e.toString()}');
    }
  }

  @override
  Future<List<Student>> getStudentsByStatus(SubscriptionStatus status) async {
    final allStudents = await getAllStudents();
    return allStudents.where((s) => s.subscriptionStatus == status).toList();
  }

  /// Save all entities
  Future<void> _saveAll(List<StudentEntity> entities) async {
    final jsonList = entities.map((e) => e.toJson()).toList();
    await LocalStorage.saveStudents(jsonList);
  }
}
