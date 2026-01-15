class PrescriptionTrackingModel {
  String medicationId; // unique ID per medication
  String medicationName;
  String doctorName;
  String status; // "taken" or "not taken"
  String? lastTakenTime; // updated when status changes
  String? dosage;
  String? quantity;
  String? refills;
  String? pharmacyName;
  String? pharmacyPhone;
  String? pharmacyAddress;
  String? additionalNotes;

  // === New fields for reminders ===
  String? reminderTime; // time for notification/reminder
  String? createdTime;  // default: time medication was created

  PrescriptionTrackingModel({
    required this.medicationId,
    required this.medicationName,
    required this.doctorName,
    this.status = 'not taken',
    this.lastTakenTime,
    this.dosage,
    this.quantity,
    this.refills,
    this.pharmacyName,
    this.pharmacyPhone,
    this.pharmacyAddress,
    this.additionalNotes,
    this.reminderTime,
    this.createdTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'medicationId': medicationId,
      'medicationName': medicationName,
      'doctorName': doctorName,
      'status': status,
      'lastTakenTime': lastTakenTime,
      'dosage': dosage,
      'quantity': quantity,
      'refills': refills,
      'pharmacyName': pharmacyName,
      'pharmacyPhone': pharmacyPhone,
      'pharmacyAddress': pharmacyAddress,
      'additionalNotes': additionalNotes,
      'reminderTime': reminderTime,
      'createdTime': createdTime,
    };
  }

  factory PrescriptionTrackingModel.fromMap(Map<String, dynamic> map) {
    return PrescriptionTrackingModel(
      medicationId: map['medicationId'] ?? '',
      medicationName: map['medicationName'] ?? '',
      doctorName: map['doctorName'] ?? '',
      status: map['status'] ?? 'not taken',
      lastTakenTime: map['lastTakenTime'],
      dosage: map['dosage'],
      quantity: map['quantity'],
      refills: map['refills'],
      pharmacyName: map['pharmacyName'],
      pharmacyPhone: map['pharmacyPhone'],
      pharmacyAddress: map['pharmacyAddress'],
      additionalNotes: map['additionalNotes'],
      reminderTime: map['reminderTime'],
      createdTime: map['createdTime'],
    );
  }
}
