/// Domain model representing a Session
/// Each session belongs to a student and tracks the date and duration
class Session {
  final int? id;
  final int studentId;
  final DateTime date;
  final double durationHours;
  final String? notes;

  Session({
    this.id,
    required this.studentId,
    required this.date,
    required this.durationHours,
    this.notes,
  });

  Session copyWith({
    int? id,
    int? studentId,
    DateTime? date,
    double? durationHours,
    String? notes,
  }) {
    return Session(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      date: date ?? this.date,
      durationHours: durationHours ?? this.durationHours,
      notes: notes ?? this.notes,
    );
  }
}

