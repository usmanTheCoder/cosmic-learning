import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/profileModel/UserIdentification.dart';
import '../../models/profileModel/profileData.dart';

class ProfileService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<ProfileData> loadUserData(String? id) async {
    final doc = await _db.collection('users').doc(id).get();
    if (!doc.exists) throw Exception('Could not load user data');

    final data = doc.data()!;
    final bookmarksSnap = await _db
        .collection('users').doc(id).collection('bookmarks')
        .count().get();
    final favoritesSnap = await _db
        .collection('users').doc(id).collection('favorites')
        .count().get();

    return ProfileData(
      UserName: data['name'] ?? 'Unknown',
      Email: data['email'] ?? 'Not provided',
      Bookmarks: bookmarksSnap.count ?? 0,
      Favourites: favoritesSnap.count ?? 0,
      ImgUrl: data['imageUrl'] ?? '',
    );
  }

  Future<bool> updateProfileData(String name, String email) async {
    try {
      final updates = <String, dynamic>{};
      if (name.isNotEmpty) updates['name'] = name;
      if (email.isNotEmpty) updates['email'] = email;
      if (updates.isNotEmpty) {
        await _db.collection('users').doc(Identification.uId).update(updates);
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> updatePassword(String password) async {
    try {
      await _auth.currentUser?.updatePassword(password);
      return true;
    } catch (_) {
      return false;
    }
  }
}
