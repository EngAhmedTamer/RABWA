/// Domain model representing monthly revenue data
class MonthlyRevenue {
  final DateTime month;
  final double totalHours;
  final double totalRevenue;
  final int sessionCount;

  MonthlyRevenue({
    required this.month,
    required this.totalHours,
    required this.totalRevenue,
    required this.sessionCount,
  });

  MonthlyRevenue copyWith({
    DateTime? month,
    double? totalHours,
    double? totalRevenue,
    int? sessionCount,
  }) {
    return MonthlyRevenue(
      month: month ?? this.month,
      totalHours: totalHours ?? this.totalHours,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      sessionCount: sessionCount ?? this.sessionCount,
    );
  }
}

