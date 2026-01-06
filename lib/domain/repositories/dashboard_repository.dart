import '../models/dashboard_stats.dart';

/// Repository interface for Dashboard statistics
/// All calculations happen in use cases, repository provides data access
abstract class DashboardRepository {
  Future<DashboardStats> getDashboardStats();
}

