part of 'revenue_cubit.dart';

/// Revenue states
class RevenueState extends Equatable {
  const RevenueState();

  @override
  List<Object?> get props => [];
}

class RevenueInitial extends RevenueState {}

class RevenueLoading extends RevenueState {}

class RevenueLoaded extends RevenueState {
  final MonthlyRevenue revenue;

  const RevenueLoaded({required this.revenue});

  @override
  List<Object?> get props => [revenue];
}

class AllRevenuesLoaded extends RevenueState {
  final List<MonthlyRevenue> revenues;

  const AllRevenuesLoaded({required this.revenues});

  @override
  List<Object?> get props => [revenues];
}

class RevenueError extends RevenueState {
  final String message;

  const RevenueError({required this.message});

  @override
  List<Object?> get props => [message];
}

