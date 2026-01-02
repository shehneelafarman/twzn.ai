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
  });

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
    );
  }

  // Optional: Convert to JSON
  String toJson() => toMap().toString();
}
