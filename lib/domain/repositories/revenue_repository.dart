import '../models/monthly_revenue.dart';

/// Repository interface for Revenue operations
abstract class RevenueRepository {
  Future<MonthlyRevenue> getMonthlyRevenue(DateTime month);
  Future<List<MonthlyRevenue>> getAllMonthlyRevenues();
}

