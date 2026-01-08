import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final double? height; // cm
  final double? weight; // kg
  final double? waist; // cm
  final int? age; // years
  final Timestamp? createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.height,
    this.weight,
    this.waist,
    this.age,
    this.createdAt,
  });

  // Create UserModel from Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      height: map['height'] != null ? (map['height'] as num).toDouble() : null,
      weight: map['weight'] != null ? (map['weight'] as num).toDouble() : null,
      waist: map['waist'] != null ? (map['waist'] as num).toDouble() : null,
      age: map['age'] != null ? (map['age'] as num).toInt() : null,
      createdAt: map['createdAt'],
    );
  }

  // Create UserModel from Firestore document
  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel.fromMap(data);
  }

  // Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'height': height,
      'weight': weight,
      'waist': waist,
      'age': age,
      'createdAt': createdAt,
    };
  }
}
