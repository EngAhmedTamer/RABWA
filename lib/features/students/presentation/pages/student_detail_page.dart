import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/animated_button.dart';
import '../../../../core/utils/date_utils.dart' as date_utils;
import '../../../../domain/models/student.dart';
import '../../../../domain/repositories/session_repository.dart';
import '../../../../di/injection_container.dart';
import '../cubit/students_cubit.dart';
import 'add_edit_student_dialog.dart';

/// Enhanced Student Detail Screen with modern design
class StudentDetailPage extends StatefulWidget {
  final int studentId;

  const StudentDetailPage({super.key, required this.studentId});

  @override
  State<StudentDetailPage> createState() => _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  late final SessionRepository _sessionRepository;

  @override
  void initState() {
    super.initState();
    _sessionRepository = getIt<SessionRepository>();
    context.read<StudentsCubit>().loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student Details',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => _showEditDialog(context),
            tooltip: 'Edit Student',
          ),
        ],
      ),
      body: BlocBuilder<StudentsCubit, StudentsState>(
        builder: (context, state) {
          if (state is StudentsLoaded) {
            try {
              final student = state.students.firstWhere(
                (s) => s.id == widget.studentId,
              );
              return _buildStudentDetails(student, isDark);
            } catch (e) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 64,
                      color: isDark ? AppColors.errorDark : AppColors.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Student not found',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    AnimatedButton(
                      text: 'Go Back',
                      icon: Icons.arrow_back_rounded,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              );
            }
          }
          return const LoadingWidget();
        },
      ),
    );
  }

  Widget _buildStudentDetails(Student student, bool isDark) {
    final statusColor = _getStatusColor(student.subscriptionStatus, isDark);
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;
    final secondaryTextColor = isDark 
        ? AppColors.darkTextSecondary 
        : AppColors.darkGray;

    return FutureBuilder(
      future: _sessionRepository.getSessionsByStudentId(student.id!),
      builder: (context, snapshot) {
        final sessions = snapshot.data ?? [];
        final totalSessions = sessions.length;
        final totalHours = sessions.fold<double>(
          0.0,
          (sum, session) => sum + session.durationHours,
        );

        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverToBoxAdapter(
                child: GlassCard(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              statusColor.withOpacity(0.3),
                              statusColor.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: statusColor.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.person_rounded,
                          size: 50,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        student.name,
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        student.email,
                        style: TextStyle(
                          fontSize: 16,
                          color: secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              statusColor.withOpacity(0.2),
                              statusColor.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getStatusText(student.subscriptionStatus),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildInfoCard(
                    'Hourly Rate',
                    '\$${student.hourlyRate.toStringAsFixed(2)}',
                    Icons.attach_money_rounded,
                    isDark ? AppColors.successDark : AppColors.success,
                    isDark,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    'Total Sessions',
                    totalSessions.toString(),
                    Icons.event_rounded,
                    isDark ? AppColors.infoDark : AppColors.info,
                    isDark,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    'Total Hours',
                    totalHours.toStringAsFixed(1),
                    Icons.access_time_rounded,
                    isDark ? AppColors.warningDark : AppColors.warning,
                    isDark,
                  ),
                  if (student.subscriptionExpiryDate != null) ...[
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      'Subscription Expiry',
                      date_utils.AppDateUtils.formatDate(
                        student.subscriptionExpiryDate!,
                      ),
                      Icons.calendar_today_rounded,
                      isDark ? AppColors.primaryBrownDark : AppColors.primaryBrown,
                      isDark,
                    ),
                  ],
                  const SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;
    final secondaryTextColor = isDark 
        ? AppColors.darkTextSecondary 
        : AppColors.darkGray;

    return GlassCard(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withOpacity(0.2),
                  color.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: secondaryTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(SubscriptionStatus status, bool isDark) {
    switch (status) {
      case SubscriptionStatus.active:
        return isDark ? AppColors.successDark : AppColors.success;
      case SubscriptionStatus.expired:
        return isDark ? AppColors.errorDark : AppColors.error;
      case SubscriptionStatus.suspended:
        return isDark ? AppColors.darkTextSecondary : AppColors.darkGray;
    }
  }

  String _getStatusText(SubscriptionStatus status) {
    switch (status) {
      case SubscriptionStatus.active:
        return 'Active';
      case SubscriptionStatus.expired:
        return 'Expired';
      case SubscriptionStatus.suspended:
        return 'Suspended';
    }
  }

  void _showEditDialog(BuildContext context) {
    final state = context.read<StudentsCubit>().state;
    if (state is StudentsLoaded) {
      try {
        final student = state.students.firstWhere(
          (s) => s.id == widget.studentId,
        );
        showDialog(
          context: context,
          builder: (context) => AddEditStudentDialog(student: student),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Student not found'),
            backgroundColor: Theme.of(context).brightness == Brightness.dark
                ? AppColors.errorDark
                : AppColors.error,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }
}
