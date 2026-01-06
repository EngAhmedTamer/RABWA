import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/usecases/dashboard/get_dashboard_stats_usecase.dart';
import '../../../../domain/models/dashboard_stats.dart';

part 'dashboard_state.dart';

/// Cubit for Dashboard
/// Fetches and manages dashboard statistics
class DashboardCubit extends Cubit<DashboardState> {
  final GetDashboardStatsUseCase getDashboardStatsUseCase;

  DashboardCubit({required this.getDashboardStatsUseCase})
      : super(DashboardInitial());

  /// Load dashboard statistics
  Future<void> loadStats() async {
    emit(DashboardLoading());
    try {
      final stats = await getDashboardStatsUseCase();
      emit(DashboardLoaded(stats: stats));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }

  /// Refresh statistics
  Future<void> refresh() async {
    await loadStats();
  }
}

