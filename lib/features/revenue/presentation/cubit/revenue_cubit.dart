import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/models/monthly_revenue.dart';
import '../../../../domain/usecases/revenue/get_monthly_revenue_usecase.dart';
import '../../../../domain/repositories/revenue_repository.dart';

part 'revenue_state.dart';

/// Cubit for Revenue management
class RevenueCubit extends Cubit<RevenueState> {
  final GetMonthlyRevenueUseCase getMonthlyRevenueUseCase;
  final RevenueRepository revenueRepository;

  RevenueCubit({
    required this.getMonthlyRevenueUseCase,
    required this.revenueRepository,
  }) : super(RevenueInitial());

  /// Load revenue for a specific month
  Future<void> loadRevenue(DateTime month) async {
    emit(RevenueLoading());
    try {
      final revenue = await getMonthlyRevenueUseCase(month);
      emit(RevenueLoaded(revenue: revenue));
    } catch (e) {
      emit(RevenueError(message: e.toString()));
    }
  }

  /// Load all monthly revenues
  Future<void> loadAllRevenues() async {
    emit(RevenueLoading());
    try {
      final revenues = await revenueRepository.getAllMonthlyRevenues();
      emit(AllRevenuesLoaded(revenues: revenues));
    } catch (e) {
      emit(RevenueError(message: e.toString()));
    }
  }
}

