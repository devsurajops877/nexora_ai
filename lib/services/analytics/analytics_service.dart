import '../../models/analytics_model.dart';

class AnalyticsService {
  // Later Firestore se replace hoga
  static List<DailyAnalytics> last7Days() {
    return List.generate(
      7,
      (i) => DailyAnalytics(
        date: DateTime.now().subtract(Duration(days: 6 - i)),
        score: 40 + i * 8,
      ),
    );
  }

  static List<DailyAnalytics> last30Days() {
    return List.generate(
      30,
      (i) => DailyAnalytics(
        date: DateTime.now().subtract(Duration(days: 29 - i)),
        score: 30 + (i % 10) * 7,
      ),
    );
  }
}

