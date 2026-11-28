/// تنسيق تاريخ عربي بسيط. العرض فقط؛ الحساب يبقى على مصدر السيرفر.
abstract final class AppDate {
  static const _months = [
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

  static String dmy(DateTime? date) {
    if (date == null) return 'غير معروف';
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  static String time(DateTime? date) {
    if (date == null) return 'غير معروف';
    final h = date.hour.toString().padLeft(2, '0');
    final m = date.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
