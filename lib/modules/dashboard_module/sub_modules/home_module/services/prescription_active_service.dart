import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/active_prescription_model.dart';

class PrescriptionActiveService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Fetch Active & Refill prescriptions with progress %
  Stream<List<ActivePrescriptionModel>> fetchActivePrescriptions() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    final requestRef =
        _firestore.collection('users').doc(user.uid).collection('prescription_requests');

    final activeRef =
        _firestore.collection('users').doc(user.uid).collection('active_prescriptions');

    return requestRef.snapshots().asyncMap((snapshot) async {
      final now = DateTime.now();
      final todayDocId = _getCurrentDate(); // e.g., "2026-01-14"
      final List<ActivePrescriptionModel> activeList = [];

      for (var doc in snapshot.docs) {
        final data = doc.data();

        final startDate = DateTime.tryParse(data['prescriptionStartDate'] ?? '');
        final expiryDate = DateTime.tryParse(data['prescriptionExpiryDate'] ?? '');
        final cycleDate = DateTime.tryParse(data['prescriptionCycleDate'] ?? '');

        if (startDate == null || expiryDate == null) continue;

        /// Status logic
        String status;
        if (expiryDate.isAfter(now)) {
          status = now.isBefore(cycleDate ?? now) || now.isAtSameMomentAs(cycleDate ?? now)
              ? 'Active'
              : 'Refill';
        } else {
          status = 'Expired';
        }

        if (status == 'Active' || status == 'Refill') {
          final progress = _calculateProgress(startDate, expiryDate);

          final model = ActivePrescriptionModel(
            medicationName: data['medicationName'] ?? '',
            dosage: data['dosage'] ?? '',
            additionalNotes: data['additionalNotes'] ?? '',
            startDate: startDate,
            expiryDate: expiryDate,
            progressPercentage: progress,
          );

          activeList.add(model);
        }
      }

      // 🔹 Store the active prescriptions in Firestore under today's date as a list
      if (activeList.isNotEmpty) {
        final List<Map<String, dynamic>> listToSave =
            activeList.map((e) => e.toMap()).toList();

        await activeRef.doc(todayDocId).set({
          'prescriptions': listToSave,
          'timestamp': FieldValue.serverTimestamp(), // optional
        });
      }

      // 🔹 Sort by start date (newest first)
      activeList.sort((a, b) => b.startDate.compareTo(a.startDate));

      return activeList;
    });
  }

  /// Calculate percentage of prescription duration completed
  int _calculateProgress(DateTime start, DateTime end) {
    final now = DateTime.now();
    if (now.isBefore(start)) return 0;
    if (now.isAfter(end)) return 100;

    final totalDays = end.difference(start).inDays;
    final passedDays = now.difference(start).inDays;

    if (totalDays <= 0) return 0;

    return ((passedDays / totalDays) * 100).round();
  }

  /// Get current date as string YYYY-MM-DD
  String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4, '0')}-"
           "${now.month.toString().padLeft(2, '0')}-"
           "${now.day.toString().padLeft(2, '0')}";
  }
}
