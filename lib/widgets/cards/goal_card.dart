import 'package:flutter/material.dart';
import '../../models/goal_model.dart';
import '../../logic/goal_logic.dart';

class GoalCard extends StatelessWidget {
  final GoalModel goal;

  const GoalCard({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    final percent = GoalLogic.progressPercent(goal);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(goal.title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(
            "${GoalLogic.typeLabel(goal.type)} • ${goal.category.name}",
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: percent),
          const SizedBox(height: 6),
          Text("${(percent * 100).toInt()}% completed"),
        ],
      ),
    );
  }
}
