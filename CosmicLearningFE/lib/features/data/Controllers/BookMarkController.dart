import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../Repositories/bookMarkRepository/bookmarkRepository.dart';

class BookmarkController extends StateNotifier<List<Map<String, dynamic>>> {

  final BookmarkRepository repository;

  BookmarkController(this.repository) : super([]);

  // Future<http.Response> addBookmark(Map article) async {
  //   return await repository.repoAddBookmark(article);
  // }
  //
  // Future<List<Map<String,dynamic>>> getBookmarks() async {
  //   return await repository.repoGetBookmarks();
  // }

  Future<List<Map<String,dynamic>>> getBookmarks() async {
    return await repository.repoGetBookmarks();
  }

  Future<http.Response> deleteBookmark(int articleId) async {
    return await repository.repoDeleteBookmark(articleId);
  }
}