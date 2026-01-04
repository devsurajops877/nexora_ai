import '../models/progress_model.dart';

class ProgressLogic {
  static int weeklyAverage(List<ProgressModel> data) {
    if (data.isEmpty) return 0;
    final total = data.fold<int>(0, (s, e) => s + e.completed);
    return (total / data.length).round();
  }

  static int improvementPercent({
    required int lastWeek,
    required int thisWeek,
  }) {
    if (lastWeek == 0) return thisWeek;
    return (((thisWeek - lastWeek) / lastWeek) * 100).round();
  }

  static int calculateStreak(List<ProgressModel> data) {
    int streak = 0;
    for (final d in data.reversed) {
      if (d.completed > 0) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }
}

