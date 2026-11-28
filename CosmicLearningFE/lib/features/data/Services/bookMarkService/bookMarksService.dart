import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/profileModel/UserIdentification.dart';

class BookmarkService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _bookmarksRef() =>
      _db.collection('users').doc(Identification.uId).collection('bookmarks');

  Future<List<Map<String, dynamic>>> fetchBookmarks() async {
    final snap = await _bookmarksRef().get();
    return snap.docs.map((d) => d.data()).toList();
  }

  Future<bool> addBookmark(Map<String, dynamic> article) async {
    try {
      final docId = article['articleId'].toString();
      final existing = await _bookmarksRef().doc(docId).get();
      if (existing.exists) return false;
      await _bookmarksRef().doc(docId).set(article);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteBookmark(dynamic articleId) async {
    try {
      await _bookmarksRef().doc(articleId.toString()).delete();
      return true;
    } catch (_) {
      return false;
    }
  }
}
