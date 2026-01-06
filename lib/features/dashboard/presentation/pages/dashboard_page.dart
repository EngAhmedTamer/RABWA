import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/stat_card.dart';
import '../cubit/dashboard_cubit.dart';

/// Enhanced Dashboard Screen with modern 3D design
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().loadStats();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
      ),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const LoadingWidget(message: 'Loading dashboard...');
          } else if (state is DashboardError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () => context.read<DashboardCubit>().loadStats(),
            );
          } else if (state is DashboardLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<DashboardCubit>().refresh(),
              color: isDark ? AppColors.primaryBrownDark : AppColors.primaryBrown,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Overview',
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: isDark 
                                  ? AppColors.darkTextPrimary 
                                  : AppColors.darkBrown,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your academy at a glance',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: isDark 
                                  ? AppColors.darkTextSecondary 
                                  : AppColors.darkGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15), // زيادة خفيفة للتناسق
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,            // خليه عمود واحد زي ما هو
                        childAspectRatio: 2.2,        // تعديل من 1.3 → 1.6 للطول الأفضل
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      delegate: SliverChildListDelegate([
                        StatCard(
                          title: 'Total Students',
                          value: state.stats.totalStudents.toString(),
                          icon: Icons.people_rounded,
                          color: isDark ? AppColors.primaryBrownDark : AppColors.primaryBrown,
                        ),
                        StatCard(
                          title: 'Monthly Sessions',
                          value: state.stats.monthlySessionsCount.toString(),
                          icon: Icons.event_rounded,
                          color: isDark ? AppColors.infoDark : AppColors.info,
                        ),
                        StatCard(
                          title: 'Monthly Hours',
                          value: state.stats.monthlyHours.toStringAsFixed(1),
                          icon: Icons.access_time_rounded,
                          color: isDark ? AppColors.warningDark : AppColors.warning,
                        ),
                        StatCard(
                          title: 'Monthly Revenue',
                          value: '\$${state.stats.monthlyRevenue.toStringAsFixed(2)}',
                          icon: Icons.attach_money_rounded,
                          color: isDark ? AppColors.successDark : AppColors.success,
                        ),
                      ]),
                    ),
                  ),

                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status Alerts',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: isDark 
                                  ? AppColors.darkTextPrimary 
                                  : AppColors.darkBrown,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        StatCard(
                          title: 'Expired Subscriptions',
                          value: state.stats.expiredSubscriptionsCount.toString(),
                          icon: Icons.warning_rounded,
                          color: isDark ? AppColors.errorDark : AppColors.error,
                          subtitle: 'Requires attention',
                        ),
                        const SizedBox(height: 16),
                        StatCard(
                          title: 'Suspended Students',
                          value: state.stats.suspendedStudentsCount.toString(),
                          icon: Icons.block_rounded,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.darkGray,
                          subtitle: 'Currently inactive',
                        ),
                        const SizedBox(height: 20),
                      ]),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
