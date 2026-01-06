/// Domain model representing a Student
/// This is the single source of truth for Student data in the domain layer
class Student {
  final int? id;
  final String name;
  final String email;
  final double hourlyRate;
  final SubscriptionStatus subscriptionStatus;
  final DateTime? subscriptionExpiryDate;
  final bool isSuspended;
  final DateTime createdAt;

  Student({
    this.id,
    required this.name,
    required this.email,
    required this.hourlyRate,
    required this.subscriptionStatus,
    this.subscriptionExpiryDate,
    this.isSuspended = false,
    required this.createdAt,
  });

  Student copyWith({
    int? id,
    String? name,
    String? email,
    double? hourlyRate,
    SubscriptionStatus? subscriptionStatus,
    DateTime? subscriptionExpiryDate,
    bool? isSuspended,
    DateTime? createdAt,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      subscriptionExpiryDate: subscriptionExpiryDate ?? this.subscriptionExpiryDate,
      isSuspended: isSuspended ?? this.isSuspended,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum SubscriptionStatus {
  active,
  expired,
  suspended,
}

