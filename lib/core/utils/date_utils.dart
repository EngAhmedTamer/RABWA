import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

/// Date utility functions
/// Centralized date formatting and manipulation
/// Note: Renamed to avoid conflict with Flutter's DateUtils
class AppDateUtils {
  /// Format date to display string
  static String formatDate(DateTime date) {
    return DateFormat(AppConstants.displayDateFormat).format(date);
  }
  
  /// Format date to database string
  static String formatDateToDb(DateTime date) {
    return DateFormat(AppConstants.dateFormat).format(date);
  }
  
  /// Format month and year
  static String formatMonthYear(DateTime date) {
    return DateFormat(AppConstants.monthYearFormat).format(date);
  }
  
  /// Get start of month
  static DateTime getStartOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }
  
  /// Get end of month
  static DateTime getEndOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59);
  }
  
  /// Check if date is in current month
  static bool isInCurrentMonth(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }
  
  /// Check if date is expired (past today)
  /// Compares only date part, not time
  static bool isExpired(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    final dateOnly = DateTime(date.year, date.month, date.day);
    final nowOnly = DateTime(now.year, now.month, now.day);
    return dateOnly.isBefore(nowOnly);
  }
  
  /// Parse date from database string
  static DateTime? parseDateFromDb(String? dateString) {
    if (dateString == null) return null;
    try {
      return DateFormat(AppConstants.dateFormat).parse(dateString);
    } catch (e) {
      return null;
    }
  }
}
