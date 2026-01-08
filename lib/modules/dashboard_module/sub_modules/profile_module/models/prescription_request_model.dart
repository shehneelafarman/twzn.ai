class PrescriptionRequestModel {
  // === Medication Information ===
  String medicationName;
  String dosage;
  String quantity;
  String refills;

  // === Prescribing Doctor ===
  String doctorName;

  // === Preferred Pharmacy ===
  String pharmacyName;
  String pharmacyPhone;
  String pharmacyAddress;

  // === Additional Notes ===
  String additionalNotes;

  // === Timestamp ===
  String createdDate; // format: YYYY-MM-DD
  String createdTime; // format: HH:mm:ss

  PrescriptionRequestModel({
    required this.medicationName,
    required this.dosage,
    required this.quantity,
    required this.refills,
    required this.doctorName,
    required this.pharmacyName,
    required this.pharmacyPhone,
    required this.pharmacyAddress,
    required this.additionalNotes,
    String? createdDate,
    String? createdTime,
  })  : createdDate = createdDate ?? _getCurrentDate(),
        createdTime = createdTime ?? _getCurrentTime();

  // === Helper methods to get current date/time ===
  static String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4,'0')}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')}";
  }

  static String _getCurrentTime() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}:${now.second.toString().padLeft(2,'0')}";
  }

  // === Convert model to Map (for database or JSON storage) ===
  Map<String, dynamic> toMap() {
    return {
      'medicationName': medicationName,
      'dosage': dosage,
      'quantity': quantity,
      'refills': refills,
      'doctorName': doctorName,
      'pharmacyName': pharmacyName,
      'pharmacyPhone': pharmacyPhone,
      'pharmacyAddress': pharmacyAddress,
      'additionalNotes': additionalNotes,
      'createdDate': createdDate,
      'createdTime': createdTime,
    };
  }

  // === Create model from Map (from database or JSON) ===
  factory PrescriptionRequestModel.fromMap(Map<String, dynamic> map) {
    return PrescriptionRequestModel(
      medicationName: map['medicationName'] ?? '',
      dosage: map['dosage'] ?? '',
      quantity: map['quantity'] ?? '',
      refills: map['refills'] ?? '',
      doctorName: map['doctorName'] ?? '',
      pharmacyName: map['pharmacyName'] ?? '',
      pharmacyPhone: map['pharmacyPhone'] ?? '',
      pharmacyAddress: map['pharmacyAddress'] ?? '',
      additionalNotes: map['additionalNotes'] ?? '',
      createdDate: map['createdDate'],
      createdTime: map['createdTime'],
    );
  }

  // Optional: Convert to JSON
  String toJson() => toMap().toString();
}
