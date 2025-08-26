import 'package:chat_app/core/localization/app_strings.dart';

class DateHelper {
  static String formatChatTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(Duration(days: 1));
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      return AppStrings.today;
    } else if (messageDate == yesterday) {
      return AppStrings.yesterday;
    } else if (now.difference(dateTime).inDays < 7) {
      // إظهار اسم اليوم
      final dayNamesAr = [
        'الأحد',
        'الاثنين',
        'الثلاثاء',
        'الأربعاء',
        'الخميس',
        'الجمعة',
        'السبت',
      ];
      final dayNamesEn = [
        'Sunday',
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
      ];
      final dayNames = AppStrings.isArabic ? dayNamesAr : dayNamesEn;
      return dayNames[dateTime.weekday % 7];
    } else {
      // إظهار التاريخ الكامل
      final monthNamesAr = [
        'يناير',
        'فبراير',
        'مارس',
        'أبريل',
        'مايو',
        'يونيو',
        'يوليو',
        'أغسطس',
        'سبتمبر',
        'أكتوبر',
        'نوفمبر',
        'ديسمبر',
      ];
      final monthNamesEn = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];
      final monthNames = AppStrings.isArabic ? monthNamesAr : monthNamesEn;
      return AppStrings.isArabic
          ? '${dateTime.day} ${monthNames[dateTime.month - 1]} ${dateTime.year}'
          : '${monthNames[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year}';
    }
  }

  static String formatMessageTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }

  static String formatLastSeenTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 5) {
      return 'متصل الآن';
    } else if (difference.inHours < 1) {
      return 'آخر ظهور منذ ${difference.inMinutes} دقيقة';
    } else if (difference.inDays < 1) {
      return 'آخر ظهور منذ ${difference.inHours} ساعة';
    } else {
      return 'آخر ظهور ${formatChatTime(dateTime)}';
    }
  }
}
