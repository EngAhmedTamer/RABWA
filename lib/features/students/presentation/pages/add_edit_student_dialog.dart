import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/animated_button.dart';
import '../../../../domain/models/student.dart';
import '../cubit/students_cubit.dart';

/// Enhanced Dialog for adding/editing a student
class AddEditStudentDialog extends StatefulWidget {
  final Student? student;

  const AddEditStudentDialog({super.key, this.student});

  @override
  State<AddEditStudentDialog> createState() => _AddEditStudentDialogState();
}

class _AddEditStudentDialogState extends State<AddEditStudentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _hourlyRateController = TextEditingController();
  DateTime? _expiryDate;
  SubscriptionStatus _status = SubscriptionStatus.active;

  @override
  void initState() {
    super.initState();
    if (widget.student != null) {
      _nameController.text = widget.student!.name;
      _emailController.text = widget.student!.email;
      _hourlyRateController.text = widget.student!.hourlyRate.toString();
      _expiryDate = widget.student!.subscriptionExpiryDate;
      _status = widget.student!.subscriptionStatus;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _hourlyRateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (picked != null) {
      setState(() {
        _expiryDate = picked;
      });
    }
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      final student = Student(
        id: widget.student?.id,
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        hourlyRate: double.parse(_hourlyRateController.text),
        subscriptionStatus: _status,
        subscriptionExpiryDate: _expiryDate,
        createdAt: widget.student?.createdAt ?? DateTime.now(),
      );

      if (widget.student == null) {
        context.read<StudentsCubit>().addStudent(student);
      } else {
        context.read<StudentsCubit>().updateStudent(student);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkTextPrimary : AppColors.darkBrown;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: GlassCard(
        padding: const EdgeInsets.all(32.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.student == null ? 'Add Student' : 'Edit Student',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _nameController,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    labelText: 'Name',
                    prefixIcon: Icon(
                      Icons.person_outlined,
                      color: isDark 
                          ? AppColors.darkTextSecondary 
                          : AppColors.primaryBrown,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: isDark 
                          ? AppColors.darkTextSecondary 
                          : AppColors.primaryBrown,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _hourlyRateController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    labelText: 'Hourly Rate (\$)',
                    prefixIcon: Icon(
                      Icons.attach_money_rounded,
                      color: isDark 
                          ? AppColors.darkTextSecondary 
                          : AppColors.primaryBrown,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter hourly rate';
                    }
                    if (double.tryParse(value) == null || double.parse(value) <= 0) {
                      return 'Please enter a valid hourly rate';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<SubscriptionStatus>(
                  value: _status,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    labelText: 'Subscription Status',
                    prefixIcon: Icon(
                      Icons.info_outlined,
                      color: isDark 
                          ? AppColors.darkTextSecondary 
                          : AppColors.primaryBrown,
                    ),
                  ),
                  items: SubscriptionStatus.values.map((status) {
                    return DropdownMenuItem(
                      value: status,
                      child: Text(_getStatusText(status)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _status = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () => _selectDate(context),
                  borderRadius: BorderRadius.circular(16),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Subscription Expiry Date',
                      prefixIcon: Icon(
                        Icons.calendar_today_rounded,
                        color: isDark 
                            ? AppColors.darkTextSecondary 
                            : AppColors.primaryBrown,
                      ),
                    ),
                    child: Text(
                      _expiryDate == null
                          ? 'Select date'
                          : _expiryDate!.toString().split(' ')[0],
                      style: TextStyle(
                        color: _expiryDate == null
                            ? (isDark 
                                ? AppColors.darkTextSecondary.withOpacity(0.6)
                                : AppColors.darkGray.withOpacity(0.6))
                            : textColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: AnimatedButton(
                        text: 'Save',
                        icon: Icons.check_rounded,
                        onPressed: _handleSave,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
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
}
