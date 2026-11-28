import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/profileModel/UserIdentification.dart';

class PlanetFavoriteService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _favoritesRef() =>
      _db.collection('users').doc(Identification.uId).collection('favorites');

  Future<bool> saveFavorite(String planetName) async {
    try {
      final docRef = _favoritesRef().doc(planetName);
      final existing = await docRef.get();
      if (existing.exists) return false;
      await docRef.set({'planetName': planetName});
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<List<String>> getFavorites() async {
    final snap = await _favoritesRef().get();
    return snap.docs
        .map((d) => d.data()['planetName'] as String)
        .toList();
  }

  Future<bool> deleteFavorite(String planetName) async {
    try {
      await _favoritesRef().doc(planetName).delete();
      return true;
    } catch (_) {
      return false;
    }
  }
}
