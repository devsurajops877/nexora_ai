import 'package:flutter/material.dart';
import '../../widgets/cards/stat_card.dart';

class DashboardStats extends StatelessWidget {
  const DashboardStats({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: const [
        StatCard(
          title: "Today's Progress",
          value: "72%",
          icon: Icons.show_chart,
        ),
        StatCard(
          title: "Active Goals",
          value: "4",
          icon: Icons.flag,
        ),
        StatCard(
          title: "Weekly Score",
          value: "89%",
          icon: Icons.trending_up,
        ),
        StatCard(
          title: "Best Streak",
          value: "12 🔥",
          icon: Icons.emoji_events,
        ),
      ],
    );
  }
}
