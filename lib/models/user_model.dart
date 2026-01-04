import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String? phone;
  final DateTime createdAt;
  final int streak;

  UserModel({
    required this.uid,
    this.phone,
    required this.createdAt,
    this.streak = 0,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      phone: map['phone'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      streak: map['streak'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'phone': phone,
      'createdAt': createdAt,
      'streak': streak,
    };
  }
}

