import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreLogger {
  static final _firestore = FirebaseFirestore.instance;

  static Future<void> logUserActivity({
    required String userId,
    required String email,
    required String action,
    required String error,
    required String time,
  }) async {
    await _firestore.collection('user_logs').add({
      'uid': userId,
      'email': email,
      'action': action,
      'error': error,
      'time': time,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
