import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/utils/date_utils.dart' as date_utils;
import '../cubit/revenue_cubit.dart';

/// Enhanced Revenue Screen with modern 3D design
class RevenuePage extends StatefulWidget {
  const RevenuePage({super.key});

  @override
  State<RevenuePage> createState() => _RevenuePageState();
}

class _RevenuePageState extends State<RevenuePage> {
  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    context.read<RevenueCubit>().loadRevenue(_selectedMonth);
  }

  Future<void> _selectMonth(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedMonth,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedMonth = DateTime(picked.year, picked.month);
      });
      if (mounted) {
        context.read<RevenueCubit>().loadRevenue(_selectedMonth);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;
    final secondaryTextColor = isDark 
        ? AppColors.darkTextSecondary 
        : AppColors.darkGray;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Revenue',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_rounded),
            onPressed: () => _selectMonth(context),
            tooltip: 'Select Month',
          ),
        ],
      ),
      body: BlocBuilder<RevenueCubit, RevenueState>(
        builder: (context, state) {
          if (state is RevenueLoading) {
            return const LoadingWidget(message: 'Loading revenue...');
          } else if (state is RevenueError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () => context.read<RevenueCubit>().loadRevenue(_selectedMonth),
            );
          } else if (state is RevenueLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<RevenueCubit>().loadRevenue(_selectedMonth),
              color: isDark ? AppColors.primaryBrownDark : AppColors.primaryBrown,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverToBoxAdapter(
                      child: GlassCard(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.calendar_month_rounded,
                                  color: isDark 
                                      ? AppColors.primaryBrownDark 
                                      : AppColors.primaryBrown,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  date_utils.AppDateUtils.formatMonthYear(_selectedMonth),
                                  style: GoogleFonts.poppins(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            _buildRevenueCard(
                              'Total Revenue',
                              '\$${state.revenue.totalRevenue.toStringAsFixed(2)}',
                              Icons.attach_money_rounded,
                              isDark ? AppColors.successDark : AppColors.success,
                              isDark,
                            ),
                            const SizedBox(height: 16),
                            _buildRevenueCard(
                              'Total Hours',
                              state.revenue.totalHours.toStringAsFixed(1),
                              Icons.access_time_rounded,
                              isDark ? AppColors.infoDark : AppColors.info,
                              isDark,
                            ),
                            const SizedBox(height: 16),
                            _buildRevenueCard(
                              'Session Count',
                              state.revenue.sessionCount.toString(),
                              Icons.event_rounded,
                              isDark ? AppColors.primaryBrownDark : AppColors.primaryBrown,
                              isDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverToBoxAdapter(
                      child: GlassCard(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Revenue Breakdown',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildBreakdownRow(
                              'Average per Session',
                              '\$${(state.revenue.totalRevenue / (state.revenue.sessionCount > 0 ? state.revenue.sessionCount : 1)).toStringAsFixed(2)}',
                              Icons.trending_up_rounded,
                              isDark,
                            ),
                            const Divider(height: 32),
                            _buildBreakdownRow(
                              'Average per Hour',
                              '\$${(state.revenue.totalRevenue / (state.revenue.totalHours > 0 ? state.revenue.totalHours : 1)).toStringAsFixed(2)}',
                              Icons.speed_rounded,
                              isDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildRevenueCard(
    String title,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.15),
            color.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withOpacity(0.3),
                  color.withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark 
                        ? AppColors.darkTextSecondary 
                        : AppColors.darkGray,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: color,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String label, String value, IconData icon, bool isDark) {
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;
    final secondaryTextColor = isDark 
        ? AppColors.darkTextSecondary 
        : AppColors.darkGray;

    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: secondaryTextColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: secondaryTextColor,
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
