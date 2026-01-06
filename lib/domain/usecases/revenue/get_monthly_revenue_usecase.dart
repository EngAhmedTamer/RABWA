import '../../models/monthly_revenue.dart';
import '../../repositories/revenue_repository.dart';

/// Use case to get monthly revenue
class GetMonthlyRevenueUseCase {
  final RevenueRepository repository;

  GetMonthlyRevenueUseCase(this.repository);

  Future<MonthlyRevenue> call(DateTime month) async {
    return await repository.getMonthlyRevenue(month);
  }
}

