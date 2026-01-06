/// Domain model representing Dashboard statistics
/// All values are calculated dynamically from stored data
class DashboardStats {
  final int totalStudents;
  final int monthlySessionsCount;
  final double monthlyHours;
  final double monthlyRevenue;
  final int expiredSubscriptionsCount;
  final int suspendedStudentsCount;

  DashboardStats({
    required this.totalStudents,
    required this.monthlySessionsCount,
    required this.monthlyHours,
    required this.monthlyRevenue,
    required this.expiredSubscriptionsCount,
    required this.suspendedStudentsCount,
  });

  DashboardStats copyWith({
    int? totalStudents,
    int? monthlySessionsCount,
    double? monthlyHours,
    double? monthlyRevenue,
    int? expiredSubscriptionsCount,
    int? suspendedStudentsCount,
  }) {
    return DashboardStats(
      totalStudents: totalStudents ?? this.totalStudents,
      monthlySessionsCount: monthlySessionsCount ?? this.monthlySessionsCount,
      monthlyHours: monthlyHours ?? this.monthlyHours,
      monthlyRevenue: monthlyRevenue ?? this.monthlyRevenue,
      expiredSubscriptionsCount: expiredSubscriptionsCount ?? this.expiredSubscriptionsCount,
      suspendedStudentsCount: suspendedStudentsCount ?? this.suspendedStudentsCount,
    );
  }
}

