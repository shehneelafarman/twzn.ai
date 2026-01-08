import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import '../models/personal_details_model.dart';

class PersonalDetailsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxBool isLoading = false.obs;

  /// Save or update personal details in Firestore
  Future<void> savePersonalDetails(PersonalDetailsModel model) async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) {
        throw Exception('User not logged in');
      }

      final docRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('personal_details')
          .doc('main'); // ✅ always same doc

      await docRef.set(model.toMap(), SetOptions(merge: true));
      // merge:true ensures update if doc exists, create if it doesn't
      Get.back();
      Get.snackbar(
        'Success',
        'Personal details saved successfully',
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

  /// Optional: Load details for pre-filling form
  Future<PersonalDetailsModel?> loadPersonalDetails() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('personal_details')
          .doc('main')
          .get();

      if (doc.exists && doc.data() != null) {
        return PersonalDetailsModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error loading personal details: $e');
      return null;
    }
  }
}
