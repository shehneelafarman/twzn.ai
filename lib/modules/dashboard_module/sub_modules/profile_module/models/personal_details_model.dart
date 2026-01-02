class PersonalDetailsModel {
  // === Basic Information ===
  String firstName;
  String lastName;
  String dob;
  String email;
  String phone;

  // === Insurance Information ===
  String insuranceProvider;
  String policyNumber;
  String groupNumber;
  String memberId;
  String effectiveDate;

  // === Emergency Contact ===
  String contactName;
  String relationship;
  String contactPhone;

  PersonalDetailsModel({
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.email,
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

  // === Convert to Map (for database or JSON storage) ===
  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'dob': dob,
      'email': email,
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

  // === Create model from Map (from database or JSON) ===
  factory PersonalDetailsModel.fromMap(Map<String, dynamic> map) {
    return PersonalDetailsModel(
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      dob: map['dob'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      insuranceProvider: map['insuranceProvider'] ?? '',
      policyNumber: map['policyNumber'] ?? '',
      groupNumber: map['groupNumber'] ?? '',
      memberId: map['memberId'] ?? '',
      effectiveDate: map['effectiveDate'] ?? '',
      contactName: map['contactName'] ?? '',
      relationship: map['relationship'] ?? '',
      contactPhone: map['contactPhone'] ?? '',
    );
  }

  // Optional: Convert to JSON string
  String toJson() => toMap().toString();
}
