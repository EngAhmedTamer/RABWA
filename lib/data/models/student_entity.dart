import 'dart:convert';
import '../../domain/models/student.dart' as domain;

/// Data model for Student
/// Maps domain model to JSON-serializable entity
class StudentEntity {
  final int? id;
  final String name;
  final String email;
  final double hourlyRate;
  final String subscriptionStatus;
  final String? subscriptionExpiryDate;
  final bool isSuspended;
  final String createdAt;

  StudentEntity({
    this.id,
    required this.name,
    required this.email,
    required this.hourlyRate,
    required this.subscriptionStatus,
    this.subscriptionExpiryDate,
    required this.isSuspended,
    required this.createdAt,
  });

  /// Convert domain model to entity
  factory StudentEntity.fromDomain(domain.Student student) {
    return StudentEntity(
      id: student.id,
      name: student.name,
      email: student.email,
      hourlyRate: student.hourlyRate,
      subscriptionStatus: _mapSubscriptionStatus(student.subscriptionStatus),
      subscriptionExpiryDate: student.subscriptionExpiryDate?.toIso8601String(),
      isSuspended: student.isSuspended,
      createdAt: student.createdAt.toIso8601String(),
    );
  }

  /// Convert entity to domain model
  domain.Student toDomain() {
    return domain.Student(
      id: id,
      name: name,
      email: email,
      hourlyRate: hourlyRate,
      subscriptionStatus: _mapSubscriptionStatusToDomain(subscriptionStatus),
      subscriptionExpiryDate: subscriptionExpiryDate != null
          ? DateTime.parse(subscriptionExpiryDate!)
          : null,
      isSuspended: isSuspended,
      createdAt: DateTime.parse(createdAt),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'hourlyRate': hourlyRate,
      'subscriptionStatus': subscriptionStatus,
      'subscriptionExpiryDate': subscriptionExpiryDate,
      'isSuspended': isSuspended,
      'createdAt': createdAt,
    };
  }

  /// Create from JSON
  factory StudentEntity.fromJson(Map<String, dynamic> json) {
    return StudentEntity(
      id: json['id'] as int?,
      name: json['name'] as String,
      email: json['email'] as String,
      hourlyRate: (json['hourlyRate'] as num).toDouble(),
      subscriptionStatus: json['subscriptionStatus'] as String,
      subscriptionExpiryDate: json['subscriptionExpiryDate'] as String?,
      isSuspended: json['isSuspended'] as bool? ?? false,
      createdAt: json['createdAt'] as String,
    );
  }

  static String _mapSubscriptionStatus(domain.SubscriptionStatus status) {
    return status.name;
  }

  static domain.SubscriptionStatus _mapSubscriptionStatusToDomain(String status) {
    return domain.SubscriptionStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => domain.SubscriptionStatus.active,
    );
  }
}
