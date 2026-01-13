import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';
import '../models/prescription_request_model.dart';

class RequestPrescriptionController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxBool isLoading = false.obs;

  Future<void> submitPrescriptionRequest(PrescriptionRequestModel model) async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) {
        throw Exception('User not logged in');
      }

      // --- Add prescription request ---
      final docRef = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('prescription_requests')
          .add({
        ...model.toMap(),
        'userId': user.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // --- Create tracking entry for today ---
      final today = _getCurrentDate();
      final medicationId = "${model.medicationName}_$today"; // unique per med per day
      final trackingRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('prescription_tracking')
          .doc(today);

      final trackingModel = PrescriptionTrackingModel(
        medicationId: medicationId,
        medicationName: model.medicationName,
        doctorName: model.doctorName,
        status: 'not taken',
        dosage: model.dosage,
        quantity: model.quantity,
        refills: model.refills,
        pharmacyName: model.pharmacyName,
        pharmacyPhone: model.pharmacyPhone,
        pharmacyAddress: model.pharmacyAddress,
        additionalNotes: model.additionalNotes,
      );

      await trackingRef.set({
        'medications': {
          trackingModel.medicationId: trackingModel.toMap(),
        }
      }, SetOptions(merge: true)); // merge ensures multiple meds per day

      Get.back();

      Get.snackbar(
        'Request Submitted',
        'Your prescription request has been sent successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success.withOpacity(0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }
}
