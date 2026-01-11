import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/routes/routes.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import '../models/user_model.dart'; // Import the UserModel

class AuthController extends GetxController {
  static AuthController instance = Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoading = false.obs;
  Rx<User?> firebaseUser = Rx<User?>(null);
  Rx<UserModel?> userModel = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    firebaseUser.bindStream(_auth.authStateChanges());
  }

  // ---------------- SIGN UP ----------------
  Future<void> signup(
    String firstName, // replaced 'name' with 'firstName'
    String email,
    String password,
    String? weightStr,
    String? waistStr,
    String? heightStr,
    String? ageStr,
  ) async {
    try {
      isLoading.value = true;

      // Convert input strings to numbers safely
      double? weight = weightStr != null && weightStr.isNotEmpty
          ? double.tryParse(weightStr)
          : null;
      double? waist = waistStr != null && waistStr.isNotEmpty
          ? double.tryParse(waistStr)
          : null;
      double? height = heightStr != null && heightStr.isNotEmpty
          ? double.tryParse(heightStr)
          : null;
      int? age = ageStr != null && ageStr.isNotEmpty
          ? int.tryParse(ageStr)
          : null;

      // Create user in Firebase Auth
      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Create UserModel with firstName instead of name
      UserModel newUser = UserModel(
        uid: cred.user!.uid,
        firstName: firstName.trim(),
        lastName: '',
        email: email.trim(),
        createdAt: Timestamp.now(),

        height: height,
        weight: weight,
        waist: waist,
        age: age,

        dob: '',
        phone: '',

        insuranceProvider: '',
        policyNumber: '',
        groupNumber: '',
        memberId: '',
        effectiveDate: '',

        contactName: '',
        relationship: '',
        contactPhone: '',
      );

      // Save to Firestore
      await _firestore
          .collection('users')
          .doc(cred.user!.uid)
          .set(newUser.toMap());

      // Fetch user data
      await fetchUser();

      Get.offAllNamed(Routes.dashboard);

      // Success snackbar
      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success.withOpacity(0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Signup failed: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- LOGIN ----------------
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Fetch user data
      await fetchUser();

      Get.offAllNamed(Routes.dashboard);

      Get.snackbar(
        'Success',
        'Logged in successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success.withOpacity(0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Login failed: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- LOGOUT ----------------
  Future<void> logout() async {
    try {
      // Reset dashboard index first
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().currentIndex.value = 0;
      }

      // Show snackbar before navigation
      Get.snackbar(
        'Success',
        'Logged out successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      // Sign out from Firebase
      await _auth.signOut();
      userModel.value = null;

      // Navigate to login
      Get.offAllNamed(Routes.login);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Logout failed: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
      );
    }
  }

  // ---------------- FETCH USER ----------------
  Future<void> fetchUser() async {
    if (firebaseUser.value == null) return;

    DocumentSnapshot doc = await _firestore
        .collection('users')
        .doc(firebaseUser.value!.uid)
        .get();

    if (doc.exists) {
      userModel.value = UserModel.fromDocument(doc);
    }
  }

  // ---------------- UPDATE USER DETAILS ----------------
  Future<void> updateUserDetails(UserModel updatedUser) async {
    if (firebaseUser.value == null) return;

    try {
      isLoading.value = true;

      await _firestore
          .collection('users')
          .doc(firebaseUser.value!.uid)
          .update(updatedUser.toMap());

      // Update local state
      userModel.value = updatedUser;
      Get.back();
      Get.snackbar(
        'Success',
        'Personal details saved successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success.withOpacity(0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error.withOpacity(0.7),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
