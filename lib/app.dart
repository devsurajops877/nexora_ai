import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'config/app_routes.dart';
import 'screens/auth/auth_wrapper.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/goals/goals_screen.dart';
import 'screens/goals/add_goal_screen.dart';
import 'screens/progress/progress_screen.dart';
import 'screens/analytics/analytics_screen.dart';
import 'screens/notifications/notification_settings_screen.dart';

class NexoraApp extends StatelessWidget {
  const NexoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NEXORA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AuthWrapper(),
      routes: {
        AppRoutes.dashboard: (_) => const DashboardScreen(),
        AppRoutes.goals: (_) => const GoalsScreen(),
        AppRoutes.addGoal: (_) => const AddGoalScreen(),
        AppRoutes.progress: (_) => const ProgressScreen(),
        AppRoutes.analytics: (_) => const AnalyticsScreen(),
        AppRoutes.notifications: (_) =>
            const NotificationSettingsScreen(),
      },
    );
  }
}
