import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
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

      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('prescription_requests')
          .add({
            ...model.toMap(),
            'userId': user.uid,
            'status': 'pending', // pending / approved / rejected
            'createdAt': FieldValue.serverTimestamp(),
          });

      Get.back();

      // ✅ Success Snackbar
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
}
