import '../../Services/bookMarkService/bookMarksService.dart';

class BookmarkRepository {
  final BookmarkService service;

  BookmarkRepository(this.service);

  Future<List<Map<String, dynamic>>> repoGetBookmarks() async {
    return await service.fetchBookmarks();
  }

  Future<bool> repoAddBookmark(Map<String, dynamic> article) async {
    return await service.addBookmark(article);
  }

  Future<bool> repoDeleteBookmark(dynamic articleId) async {
    return await service.deleteBookmark(articleId);
  }
}
