import '../models/goal_model.dart';

class GoalLogic {
  static double progressPercent(GoalModel goal) {
    return (goal.progress / goal.target).clamp(0, 1);
  }

  static String typeLabel(GoalType type) {
    switch (type) {
      case GoalType.daily:
        return "Daily";
      case GoalType.weekly:
        return "Weekly";
      case GoalType.monthly:
        return "Monthly";
    }
  }
}

