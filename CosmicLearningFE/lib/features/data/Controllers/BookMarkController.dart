import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Repositories/bookMarkRepository/bookmarkRepository.dart';

class BookmarkController extends StateNotifier<List<Map<String, dynamic>>> {
  final BookmarkRepository repository;

  BookmarkController(this.repository) : super([]);

  Future<List<Map<String, dynamic>>> getBookmarks() async {
    return await repository.repoGetBookmarks();
  }

  Future<bool> addBookmark(Map<String, dynamic> article) async {
    return await repository.repoAddBookmark(article);
  }

  Future<bool> deleteBookmark(dynamic articleId) async {
    return await repository.repoDeleteBookmark(articleId);
  }
}
