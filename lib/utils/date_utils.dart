class DateHelper {
  static String format(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }

  static DateTime startOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  static List<DateTime> last7Days() {
    return List.generate(
      7,
      (i) => DateTime.now().subtract(Duration(days: i)),
    ).reversed.toList();
  }
}

