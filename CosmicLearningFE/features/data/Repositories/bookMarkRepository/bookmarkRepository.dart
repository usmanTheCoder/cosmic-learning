import 'package:http/http.dart' as http;

import '../../Services/bookMarkService/bookMarksService.dart';

class BookmarkRepository {

  final BookmarkService service;

  BookmarkRepository(this.service);

  Future<List<Map<String,dynamic>>> repoGetBookmarks() async {
    return await service.fetchBookmarks();
  }

  // Future repoAddBookmark(Map article) async {
  //   return await service.addBookmark(article);
  // }

  Future<http.Response> repoDeleteBookmark(int articleId) async {
    return await service.deleteBookmark(articleId);
  }
}