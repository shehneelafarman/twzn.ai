import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../models/prescription_request_model.dart';

class PrescriptionsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxList<PrescriptionRequestModel> requestsList = <PrescriptionRequestModel>[].obs;
  RxList<PrescriptionRequestModel> historyList = <PrescriptionRequestModel>[].obs;
  RxBool isLoading = true.obs;

  StreamSubscription? _subscription;

  @override
  void onInit() {
    super.onInit();
    _listenToPrescriptions();
  }

  void _listenToPrescriptions() {
    final user = _auth.currentUser;
    if (user == null) return;

    // Listen to real-time updates
    _subscription = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_requests')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      final now = DateTime.now();
      List<PrescriptionRequestModel> requests = [];
      List<PrescriptionRequestModel> history = [];

      for (var doc in snapshot.docs) {
        final model = PrescriptionRequestModel.fromMap(doc.data());

        final expiryDate = DateTime.tryParse(model.prescriptionExpiryDate) ?? now;
        final cycleDate = DateTime.tryParse(model.prescriptionCycleDate) ?? now;

        if (expiryDate.isAfter(now)) {
          // Requests tab
          if (now.isBefore(cycleDate) || now.isAtSameMomentAs(cycleDate)) {
            model.status = 'Active';
          } else {
            model.status = 'Refill';
          }
          requests.add(model);
        } else {
          // History tab
          history.add(model);
        }
      }

      // Update the lists
      requestsList.value = requests;
      historyList.value = history;
      isLoading.value = false;
    }, onError: (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    _subscription?.cancel(); // Cancel subscription to avoid memory leaks
    super.onClose();
  }
}
