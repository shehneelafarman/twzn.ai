import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_request_model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';

class PrescriptionTrackingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String formatTo12Hour(String time24) {
    if (time24.isEmpty) return '';
    try {
      final parts = time24.split(':');
      int hour = int.parse(parts[0]);
      final minute = parts[1];
      final period = hour >= 12 ? 'PM' : 'AM';
      hour = hour % 12 == 0 ? 12 : hour % 12;
      return '$hour:$minute $period';
    } catch (e) {
      return time24; // fallback
    }
  }

  /// Fetch today's medications and keep tracking in sync with prescription_requests
  Stream<List<PrescriptionTrackingModel>> fetchTodayMedications() {
    final user = _auth.currentUser;
    if (user == null) return Stream<List<PrescriptionTrackingModel>>.value([]);

    final today = _getCurrentDate();
    final trackingDocRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_tracking')
        .doc(today);

    final requestsRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_requests');

    // Listen to both tracking and requests
    return trackingDocRef.snapshots().asyncMap((trackingSnapshot) async {
      // 1️⃣ Get current active/refill prescriptions
      final requestSnapshot = await requestsRef.get();
      final now = DateTime.now();

      Map<String, PrescriptionTrackingModel> trackingMap = {};

      if (trackingSnapshot.exists && trackingSnapshot.data() != null) {
        final medsMap = Map<String, dynamic>.from(
          trackingSnapshot.get('medications') ?? {},
        );
        medsMap.forEach((key, value) {
          trackingMap[key] = PrescriptionTrackingModel.fromMap(
            Map<String, dynamic>.from(value),
          );
        });
      }

      for (var doc in requestSnapshot.docs) {
        final request = PrescriptionRequestModel.fromMap(doc.data());
        final expiryDate =
            DateTime.tryParse(request.prescriptionExpiryDate) ?? now;
        final cycleDate =
            DateTime.tryParse(request.prescriptionCycleDate) ?? now;

        String status;
        if (expiryDate.isAfter(now)) {
          status = now.isBefore(cycleDate) || now.isAtSameMomentAs(cycleDate)
              ? 'Active'
              : 'Refill';
        } else {
          status = 'Expired';
        }

        // Only track Active or Refill prescriptions
        if (status == 'Active' || status == 'Refill') {
          final medId = "${request.medicationName}_${doc.id}";

          // If it exists, keep existing taken/not taken status
          final existing = trackingMap[medId];

          // ✅ New: set reminderTime = existing or createdTime from prescription_requests
          final createdTime = request.createdTime;
          final reminderTime = existing?.reminderTime ?? createdTime;

          trackingMap[medId] = PrescriptionTrackingModel(
            medicationId: medId,
            medicationName: request.medicationName,
            doctorName: request.doctorName,
            dosage: request.dosage,
            quantity: request.quantity,
            refills: request.refills,
            pharmacyName: request.pharmacyName,
            pharmacyPhone: request.pharmacyPhone,
            pharmacyAddress: request.pharmacyAddress,
            additionalNotes: request.additionalNotes,
            status: existing?.status ?? 'not taken',
            lastTakenTime: existing?.lastTakenTime ?? '',
            createdTime: createdTime,
            reminderTime: reminderTime,
          );
        }
      }

      // 2️⃣ Update Firestore to reflect the synced medications
      final medsToSave = <String, dynamic>{};
      trackingMap.forEach((key, value) {
        medsToSave[key] = value.toMap();
      });

      await trackingDocRef.set({
        'medications': medsToSave,
      }, SetOptions(merge: true));

      // 3️⃣ Return list
      return trackingMap.values.toList();
    });
  }

  /// Toggle status and update lastTakenTime
  Future<void> toggleStatus(PrescriptionTrackingModel med) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final today = _getCurrentDate();
    final docRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_tracking')
        .doc(today);

    final isTaken = med.status == 'taken';

    med.status = isTaken ? 'not taken' : 'taken';
    med.lastTakenTime = isTaken ? '' : _getCurrentTime();

    await docRef.set({
      'medications': {med.medicationId: med.toMap()},
    }, SetOptions(merge: true));
  }

  Future<void> updateReminderTime(
    PrescriptionTrackingModel med,
    TimeOfDay time,
  ) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final today = _getCurrentDate();
    final docRef = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_tracking')
        .doc(today);

    // Save as "HH:mm" format
    final timeStr =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

    med.reminderTime = timeStr;

    await docRef.set({
      'medications': {med.medicationId: med.toMap()},
    }, SetOptions(merge: true));
  }

  /// Convert "HH:mm:ss" or "HH:mm" string to 12-hour format like "08:30 AM"
  String formatTimeTo12Hour(String time) {
    try {
      final parts = time.split(':');
      int hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final period = hour >= 12 ? 'PM' : 'AM';
      hour = hour % 12 == 0 ? 12 : hour % 12;
      final minStr = minute.toString().padLeft(2, '0');
      return '$hour:$minStr $period';
    } catch (e) {
      return time;
    }
  }

  /// Convert string "HH:mm:ss" to TimeOfDay for showTimePicker
  TimeOfDay parseTime(String time) {
    try {
      final parts = time.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      return TimeOfDay(hour: hour, minute: minute);
    } catch (e) {
      return TimeOfDay.now();
    }
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.day.toString().padLeft(2, '0')}";
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2, '0')}:"
        "${now.minute.toString().padLeft(2, '0')}:"
        "${now.second.toString().padLeft(2, '0')}";
  }
}
