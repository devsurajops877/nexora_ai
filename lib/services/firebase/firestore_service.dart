import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/goal_model.dart';
import '../../models/progress_model.dart';
import '../../models/user_model.dart';

class FirestoreService {
  static final _firestore = FirebaseFirestore.instance;

  static Future<void> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toMap());
  }

  static Future<void> addGoal(String uid, GoalModel goal) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('goals')
        .doc(goal.id)
        .set(goal.toMap());
  }

  static Future<void> updateGoal(String uid, GoalModel goal) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('goals')
        .doc(goal.id)
        .update(goal.toMap());
  }

  static Future<void> deleteGoal(String uid, String goalId) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('goals')
        .doc(goalId)
        .delete();
  }

  static Stream<List<GoalModel>> streamGoals(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('goals')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => GoalModel.fromMap(doc.data(), doc.id)).toList());
  }

  static Future<void> addProgress(String uid, ProgressModel progress) async {
    final dateKey = "${progress.date.year}-${progress.date.month}-${progress.date.day}";
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('progress')
        .doc(dateKey)
        .set(progress.toMap());
  }

  static Stream<List<ProgressModel>> streamProgress(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('progress')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProgressModel.fromMap(doc.data()))
            .toList());
  }
}

