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

  _subscription = _firestore
      .collection('users')
      .doc(user.uid)
      .collection('prescription_requests')
      .orderBy('createdAt', descending: true)
      .snapshots()
      .listen((snapshot) async {
    final now = DateTime.now();
    List<PrescriptionRequestModel> requests = [];
    List<PrescriptionRequestModel> history = [];

    for (var doc in snapshot.docs) {
      final model = PrescriptionRequestModel.fromMap(doc.data());

      final expiryDate =
          DateTime.tryParse(model.prescriptionExpiryDate) ?? now;
      final cycleDate = DateTime.tryParse(model.prescriptionCycleDate) ?? now;

      String newStatus;

      if (expiryDate.isAfter(now)) {
        // Requests tab
        if (now.isBefore(cycleDate) || now.isAtSameMomentAs(cycleDate)) {
          newStatus = 'Active';
        } else {
          newStatus = 'Refill';
        }
        requests.add(model);
      } else {
        // History tab
        newStatus = 'Expired';
        history.add(model);
      }

      // Only update Firestore if status has changed
      if (model.status != newStatus) {
        model.status = newStatus;
        try {
          await _firestore
              .collection('users')
              .doc(user.uid)
              .collection('prescription_requests')
              .doc(doc.id)
              .update({'status': newStatus});
        } catch (e) {
          print('Failed to update status in Firestore: $e');
        }
      }
    }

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
