import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../models/prescription_request_model.dart';

class PrescriptionsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxList<PrescriptionRequestModel> requestsList = <PrescriptionRequestModel>[].obs;
  RxList<PrescriptionRequestModel> historyList = <PrescriptionRequestModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPrescriptions();
  }
Future<void> fetchPrescriptions() async {
  try {
    isLoading.value = true;
    final user = _auth.currentUser;
    if (user == null) return;

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('prescription_requests')
        .orderBy('createdAt', descending: true)
        .get();

    final now = DateTime.now();

    List<PrescriptionRequestModel> requests = [];
    List<PrescriptionRequestModel> history = [];

    for (var doc in snapshot.docs) {
      final model = PrescriptionRequestModel.fromMap(doc.data());

      // Parse dates
      final expiryDate = DateTime.tryParse(model.prescriptionExpiryDate) ?? now;
      final cycleDate = DateTime.tryParse(model.prescriptionCycleDate) ?? now;

      if (expiryDate.isAfter(now)) {
        // Requests tab logic
        if (now.isBefore(cycleDate) || now.isAtSameMomentAs(cycleDate)) {
          model.status = 'Active';
        } else {
          model.status = 'Refill';
        }
        requests.add(model);
      } else {
        // Expired or today => History Tab
        history.add(model);
      }
    }

    // Update lists
    requestsList.value = requests;
    historyList.value = history;
  } catch (e) {
    Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
  } finally {
    isLoading.value = false;
  }
}

}
