import 'package:flutter/material.dart';
import '../../models/progress_model.dart';
import '../../logic/progress_logic.dart';
import '../../widgets/progress/progress_ring.dart';
import 'progress_timeline.dart';
import 'streak_widget.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo data (later Firestore se aayega)
    final progressData = List.generate(
      7,
      (i) => ProgressModel(
        date: DateTime.now().subtract(Duration(days: 6 - i)),
        completed: 50 + i * 5,
      ),
    );

    final weeklyAvg = ProgressLogic.weeklyAverage(progressData);
    final lastWeek = 60;
    final improvement = ProgressLogic.improvementPercent(
      lastWeek: lastWeek,
      thisWeek: weeklyAvg,
    );
    final streak = ProgressLogic.calculateStreak(progressData);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Progress")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: ProgressRing(percent: weeklyAvg / 100),
          ),
          const SizedBox(height: 16),
          Center(child: StreakWidget(streak: streak)),
          const SizedBox(height: 16),
          Text(
            "You are $improvement% better than last week 💪",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 24),
          const Text(
            "Last 7 days",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ProgressTimeline(data: progressData),
        ],
      ),
    );
  }
}

