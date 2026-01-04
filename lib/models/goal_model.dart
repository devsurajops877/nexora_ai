import 'package:cloud_firestore/cloud_firestore.dart';

enum GoalType { daily, weekly, monthly }
enum GoalCategory { career, health, study }

class GoalModel {
  final String id;
  final String title;
  final GoalType type;
  final GoalCategory category;
  final int target;
  final int progress;
  final DateTime deadline;
  final bool reminder;

  GoalModel({
    required this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.target,
    required this.progress,
    required this.deadline,
    required this.reminder,
  });

  factory GoalModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GoalModel(
      id: doc.id,
      title: data['title'],
      type: GoalType.values[data['type']],
      category: GoalCategory.values[data['category']],
      target: data['target'],
      progress: data['progress'],
      deadline: (data['deadline'] as Timestamp).toDate(),
      reminder: data['reminder'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'type': type.index,
      'category': category.index,
      'target': target,
      'progress': progress,
      'deadline': deadline,
      'reminder': reminder,
      'createdAt': DateTime.now(),
    };
  }
}


