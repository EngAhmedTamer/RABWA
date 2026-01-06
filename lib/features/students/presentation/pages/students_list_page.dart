import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/animated_button.dart';
import '../../../../domain/models/student.dart';
import '../cubit/students_cubit.dart';
import 'add_edit_student_dialog.dart';

/// Enhanced Students List Screen with modern design
class StudentsListPage extends StatefulWidget {
  const StudentsListPage({super.key});

  @override
  State<StudentsListPage> createState() => _StudentsListPageState();
}

class _StudentsListPageState extends State<StudentsListPage> {
  @override
  void initState() {
    super.initState();
    context.read<StudentsCubit>().loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Students',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => _showAddStudentDialog(context),
            tooltip: 'Add Student',
          ),
        ],
      ),
      body: BlocBuilder<StudentsCubit, StudentsState>(
        builder: (context, state) {
          if (state is StudentsLoading) {
            return const LoadingWidget(message: 'Loading students...');
          } else if (state is StudentsError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () => context.read<StudentsCubit>().loadStudents(),
            );
          } else if (state is StudentsLoaded) {
            if (state.students.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outlined,
                        size: 80,
                        color: isDark 
                            ? AppColors.darkTextSecondary 
                            : AppColors.darkGray,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'No students yet',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: isDark 
                              ? AppColors.darkTextPrimary 
                              : AppColors.darkBrown,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add your first student to get started',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark 
                              ? AppColors.darkTextSecondary 
                              : AppColors.darkGray,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      AnimatedButton(
                        text: 'Add First Student',
                        icon: Icons.add_rounded,
                        onPressed: () => _showAddStudentDialog(context),
                      ),
                    ],
                  ),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () => context.read<StudentsCubit>().loadStudents(),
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
                            'All Students',
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: isDark 
                                  ? AppColors.darkTextPrimary 
                                  : AppColors.darkBrown,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${state.students.length} ${state.students.length == 1 ? 'student' : 'students'}',
                            style: TextStyle(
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
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final student = state.students[index];
                          return TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: Duration(milliseconds: 300 + (index * 50)),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return Opacity(
                                opacity: value,
                                child: Transform.translate(
                                  offset: Offset(0, 20 * (1 - value)),
                                  child: child,
                                ),
                              );
                            },
                            child: _buildStudentCard(context, student, isDark),
                          );
                        },
                        childCount: state.students.length,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddStudentDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          'Add Student',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildStudentCard(BuildContext context, Student student, bool isDark) {
    final statusColor = _getStatusColor(student.subscriptionStatus, isDark);
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;
    final secondaryTextColor = isDark 
        ? AppColors.darkTextSecondary 
        : AppColors.darkGray;
    
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 16),
      enableAnimation: true,
      onTap: () {
        context.go('/main/students/${student.id}');
      },
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    statusColor.withOpacity(0.2),
                    statusColor.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: statusColor.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.person_rounded,
                color: statusColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.name,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    student.email,
                    style: TextStyle(
                      fontSize: 14,
                      color: secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              statusColor.withOpacity(0.2),
                              statusColor.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _getStatusText(student.subscriptionStatus),
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark 
                              ? AppColors.darkSurfaceVariant 
                              : AppColors.lightGray,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '\$${student.hourlyRate.toStringAsFixed(2)}/hr',
                          style: TextStyle(
                            fontSize: 10,
                            color: secondaryTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PopupMenuButton(
              icon: Icon(
                Icons.more_vert_rounded,
                color: secondaryTextColor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.edit_rounded, size: 20, color: secondaryTextColor),
                      const SizedBox(width: 12),
                      const Text('Edit'),
                    ],
                  ),
                  onTap: () {
                    Future.delayed(
                      const Duration(milliseconds: 100),
                      () => _showEditStudentDialog(context, student),
                    );
                  },
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(
                        student.isSuspended 
                            ? Icons.check_circle_outline_rounded 
                            : Icons.pause_circle_outline_rounded,
                        size: 20,
                        color: secondaryTextColor,
                      ),
                      const SizedBox(width: 12),
                      Text(student.isSuspended ? 'Activate' : 'Suspend'),
                    ],
                  ),
                  onTap: () {
                    if (student.isSuspended) {
                      context.read<StudentsCubit>().activateStudent(student.id!);
                    } else {
                      context.read<StudentsCubit>().suspendStudent(student.id!);
                    }
                  },
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline_rounded, 
                        size: 20, 
                        color: isDark ? AppColors.errorDark : AppColors.error),
                      const SizedBox(width: 12),
                      Text(
                        'Delete',
                        style: TextStyle(
                          color: isDark ? AppColors.errorDark : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    _showDeleteConfirmation(context, student);
                  },
                ),
              ],
            ),
          ],
        ),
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

  void _showAddStudentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddEditStudentDialog(),
    );
  }

  void _showEditStudentDialog(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (context) => AddEditStudentDialog(student: student),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Student student) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: Text(
          'Delete Student',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${student.name}? This action cannot be undone.',
          style: const TextStyle(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<StudentsCubit>().deleteStudent(student.id!);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: isDark ? AppColors.errorDark : AppColors.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
