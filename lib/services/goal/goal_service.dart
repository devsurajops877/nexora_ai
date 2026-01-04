import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/goal_model.dart';

class GoalService {
  static final _db = FirebaseFirestore.instance;

  static bool get _firebaseEnabled =>
      kIsWeb || Platform.isAndroid || Platform.isIOS;

  static Future<void> addGoal(String uid, GoalModel goal) async {
    if (!_firebaseEnabled) return;

    await _db
        .collection('users')
        .doc(uid)
        .collection('goals')
        .add(goal.toMap());
  }

  static Stream<List<GoalModel>> goalsStream(String uid) {
    if (!_firebaseEnabled) {
      return Stream.value([]);
    }

    return _db
        .collection('users')
        .doc(uid)
        .collection('goals')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((e) => GoalModel.fromFirestore(e)).toList(),
        );
  }
}

