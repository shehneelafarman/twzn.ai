
class ActivePrescriptionModel {
  final String medicationName;
  final String dosage;
  final String additionalNotes;
  final DateTime startDate;
  final DateTime expiryDate;
  final int progressPercentage;

  ActivePrescriptionModel({
    required this.medicationName,
    required this.dosage,
    required this.additionalNotes,
    required this.startDate,
    required this.expiryDate,
    required this.progressPercentage,
  });

  /// Convert model to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'medicationName': medicationName,
      'dosage': dosage,
      'additionalNotes': additionalNotes,
      'prescriptionStartDate': startDate.toIso8601String(),
      'prescriptionExpiryDate': expiryDate.toIso8601String(),
      'progressPercentage': progressPercentage,
    };
  }

  /// Create model from Firestore Map
  factory ActivePrescriptionModel.fromMap(Map<String, dynamic> map) {
    return ActivePrescriptionModel(
      medicationName: map['medicationName'] ?? '',
      dosage: map['dosage'] ?? '',
      additionalNotes: map['additionalNotes'] ?? '',
      startDate: DateTime.tryParse(map['prescriptionStartDate'] ?? '') ??
          DateTime.now(),
      expiryDate: DateTime.tryParse(map['prescriptionExpiryDate'] ?? '') ??
          DateTime.now(),
      progressPercentage: map['progressPercentage'] ?? 0,
    );
  }
}
