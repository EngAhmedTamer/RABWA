import 'dart:convert';
import '../../domain/models/session.dart' as domain;

/// Data model for Session
class SessionEntity {
  final int? id;
  final int studentId;
  final String date;
  final double durationHours;
  final String? notes;

  SessionEntity({
    this.id,
    required this.studentId,
    required this.date,
    required this.durationHours,
    this.notes,
  });

  /// Convert domain model to entity
  factory SessionEntity.fromDomain(domain.Session session) {
    return SessionEntity(
      id: session.id,
      studentId: session.studentId,
      date: session.date.toIso8601String(),
      durationHours: session.durationHours,
      notes: session.notes,
    );
  }

  /// Convert entity to domain model
  domain.Session toDomain() {
    return domain.Session(
      id: id,
      studentId: studentId,
      date: DateTime.parse(date),
      durationHours: durationHours,
      notes: notes,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'date': date,
      'durationHours': durationHours,
      'notes': notes,
    };
  }

  /// Create from JSON
  factory SessionEntity.fromJson(Map<String, dynamic> json) {
    return SessionEntity(
      id: json['id'] as int?,
      studentId: json['studentId'] as int,
      date: json['date'] as String,
      durationHours: (json['durationHours'] as num).toDouble(),
      notes: json['notes'] as String?,
    );
  }
}
