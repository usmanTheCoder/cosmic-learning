import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SettingsRepository {
  final _db = FirebaseFirestore.instance;

  Future<bool> togglePushNotifications(String userId) async {
    try {
      final doc = await _db.collection('users').doc(userId).get();
      final current = doc.data()?['pushNotifications'] ?? true;
      await _db.collection('users').doc(userId).update({'pushNotifications': !current});
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> toggleDoNotDisturb(String userId) async {
    try {
      final doc = await _db.collection('users').doc(userId).get();
      final current = doc.data()?['doNotDisturb'] ?? false;
      await _db.collection('users').doc(userId).update({'doNotDisturb': !current});
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteAccount(String userId) async {
    try {
      await _db.collection('users').doc(userId).delete();
      await FirebaseAuth.instance.currentUser?.delete();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<Map<String, dynamic>?> getUser(String userId) async {
    final doc = await _db.collection('users').doc(userId).get();
    return doc.exists ? doc.data() : null;
  }
}
