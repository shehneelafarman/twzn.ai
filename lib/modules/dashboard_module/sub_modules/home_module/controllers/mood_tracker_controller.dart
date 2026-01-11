import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Mood Entry Model
class MoodEntry {
  final int mood;
  final String notes;
  final DateTime timestamp;

  MoodEntry({
    required this.mood,
    required this.notes,
    required this.timestamp,
  });
}

class MoodTrackerController extends GetxController {
  var selectedMood = 0.obs;
  TextEditingController notesController = TextEditingController();
  var recentEntries = <MoodEntry>[].obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void selectMood(int mood) => selectedMood.value = mood;

  Future<void> saveMood() async {
    final user = _auth.currentUser;
    if (user == null || selectedMood.value == 0) return;

    final entry = {
      'mood': selectedMood.value,
      'notes': notesController.text,
      'timestamp': DateTime.now(),
    };

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('mood_entries')
        .add(entry);

    resetMood(); // Reset after saving
  }

  void fetchRecentEntries() {
    final user = _auth.currentUser;
    if (user == null) return;

    _firestore
        .collection('users')
        .doc(user.uid)
        .collection('mood_entries')
        .orderBy('timestamp', descending: true)
        .limit(10)
        .snapshots()
        .listen((snapshot) {
      recentEntries.value = snapshot.docs.map((doc) {
        final data = doc.data();
        return MoodEntry(
          mood: data['mood'] ?? 5,
          notes: data['notes'] ?? "",
          timestamp: (data['timestamp'] as Timestamp).toDate(),
        );
      }).toList();
    });
  }

  void resetMood() {
    selectedMood.value = 0;
    notesController.clear();
  }

  @override
  void onInit() {
    super.onInit();
    fetchRecentEntries();
    resetMood(); // Reset when controller is initialized
  }

  @override
  void onClose() {
    notesController.dispose();
    super.onClose();
  }
}
