import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final Timestamp createdAt;

  final double? height;
  final double? weight;
  final double? waist;
  final int? age;

  // Personal details
  final String firstName; // used instead of 'name'
  final String lastName;
  final String dob;
  final String phone;

  // Insurance info
  final String insuranceProvider;
  final String policyNumber;
  final String groupNumber;
  final String memberId;
  final String effectiveDate;

  // Emergency contact
  final String contactName;
  final String relationship;
  final String contactPhone;

  UserModel({
    required this.uid,
    required this.firstName, // replaces 'name'
    required this.email,
    required this.createdAt,
    this.height,
    this.weight,
    this.waist,
    this.age,
    required this.lastName,
    required this.dob,
    required this.phone,
    required this.insuranceProvider,
    required this.policyNumber,
    required this.groupNumber,
    required this.memberId,
    required this.effectiveDate,
    required this.contactName,
    required this.relationship,
    required this.contactPhone,
  });

  // ===== fromDocument =====
  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: data['uid'] ?? '',
      firstName: data['firstName'] ?? '',
      email: data['email'] ?? '',
      createdAt: data['createdAt'] ?? Timestamp.now(),
      height: (data['height'] as num?)?.toDouble(),
      weight: (data['weight'] as num?)?.toDouble(),
      waist: (data['waist'] as num?)?.toDouble(),
      age: data['age'] as int?,
      lastName: data['lastName'] ?? '',
      dob: data['dob'] ?? '',
      phone: data['phone'] ?? '',
      insuranceProvider: data['insuranceProvider'] ?? '',
      policyNumber: data['policyNumber'] ?? '',
      groupNumber: data['groupNumber'] ?? '',
      memberId: data['memberId'] ?? '',
      effectiveDate: data['effectiveDate'] ?? '',
      contactName: data['contactName'] ?? '',
      relationship: data['relationship'] ?? '',
      contactPhone: data['contactPhone'] ?? '',
    );
  }

  // ===== toMap =====
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'firstName': firstName, // replaces 'name'
      'email': email,
      'createdAt': createdAt,
      'height': height,
      'weight': weight,
      'waist': waist,
      'age': age,
      'lastName': lastName,
      'dob': dob,
      'phone': phone,
      'insuranceProvider': insuranceProvider,
      'policyNumber': policyNumber,
      'groupNumber': groupNumber,
      'memberId': memberId,
      'effectiveDate': effectiveDate,
      'contactName': contactName,
      'relationship': relationship,
      'contactPhone': contactPhone,
    };
  }

  // ===== copyWith =====
  UserModel copyWith({
    String? uid,
    String? firstName,
    String? email,
    Timestamp? createdAt,
    double? height,
    double? weight,
    double? waist,
    int? age,
    String? lastName,
    String? dob,
    String? phone,
    String? insuranceProvider,
    String? policyNumber,
    String? groupNumber,
    String? memberId,
    String? effectiveDate,
    String? contactName,
    String? relationship,
    String? contactPhone,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      firstName: firstName ?? this.firstName,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      waist: waist ?? this.waist,
      age: age ?? this.age,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      phone: phone ?? this.phone,
      insuranceProvider: insuranceProvider ?? this.insuranceProvider,
      policyNumber: policyNumber ?? this.policyNumber,
      groupNumber: groupNumber ?? this.groupNumber,
      memberId: memberId ?? this.memberId,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      contactName: contactName ?? this.contactName,
      relationship: relationship ?? this.relationship,
      contactPhone: contactPhone ?? this.contactPhone,
    );
  }
}
