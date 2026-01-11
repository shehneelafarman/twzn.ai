class PrescriptionRequestModel {
  // === Existing fields ===
  String medicationName;
  String dosage;
  String quantity;
  String refills;
  String doctorName;
  String pharmacyName;
  String pharmacyPhone;
  String pharmacyAddress;
  String additionalNotes;
  String createdDate;
  String createdTime;

  // === New fields ===
  String prescriptionStartDate;
  String prescriptionExpiryDate;
  String prescriptionCycleDate;

  /// Status for requests tab
  String status; // Active / Refill / Pending etc.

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
    String? prescriptionStartDate,
    String? prescriptionExpiryDate,
    String? prescriptionCycleDate,
    this.status = '',
  })  : createdDate = createdDate ?? _getCurrentDate(),
        createdTime = createdTime ?? _getCurrentTime(),
        prescriptionStartDate = prescriptionStartDate ?? _getCurrentDate(),
        prescriptionExpiryDate = prescriptionExpiryDate ??
            _calculateExpiryDate(quantity, refills),
        prescriptionCycleDate =
            prescriptionCycleDate ?? _calculateCycleDate(quantity);

  // === Helper functions ===
  static String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4,'0')}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')}";
  }

  static String _getCurrentTime() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}:${now.second.toString().padLeft(2,'0')}";
  }

  static String _calculateExpiryDate(String quantityStr, String refillsStr) {
    final quantity = int.tryParse(quantityStr) ?? 0;
    final refills = int.tryParse(refillsStr) ?? 0;
    final now = DateTime.now();
    final expiryDate = now.add(Duration(days: quantity * refills));
    return "${expiryDate.year.toString().padLeft(4,'0')}-${expiryDate.month.toString().padLeft(2,'0')}-${expiryDate.day.toString().padLeft(2,'0')}";
  }

  static String _calculateCycleDate(String quantityStr) {
    final quantity = int.tryParse(quantityStr) ?? 0;
    final now = DateTime.now();
    final cycleDate = now.add(Duration(days: quantity));
    return "${cycleDate.year.toString().padLeft(4,'0')}-${cycleDate.month.toString().padLeft(2,'0')}-${cycleDate.day.toString().padLeft(2,'0')}";
  }

  // === toMap & fromMap ===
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
      'prescriptionStartDate': prescriptionStartDate,
      'prescriptionExpiryDate': prescriptionExpiryDate,
      'prescriptionCycleDate': prescriptionCycleDate,
      'status': status,
    };
  }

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
      prescriptionStartDate: map['prescriptionStartDate'],
      prescriptionExpiryDate: map['prescriptionExpiryDate'],
      prescriptionCycleDate: map['prescriptionCycleDate'],
      status: map['status'] ?? '',
    );
  }
}
