import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../data/Controllers/BookMarkController.dart';
import '../../../data/Repositories/bookMarkRepository/bookmarkRepository.dart';
import '../../../data/Services/bookMarkService/bookMarksService.dart';



final bookmarksServiceProvider = Provider((ref) => BookmarkService());

final bookmarkRepositoryProvider =
Provider((ref) =>
    BookmarkRepository(ref.read(bookmarksServiceProvider)));


final bookmarkControllerProvider =
StateNotifierProvider<BookmarkController,List<Map<String, dynamic>>>(
        (ref) => BookmarkController(
        ref.read(bookmarkRepositoryProvider)));


final bookmarksProvider =
FutureProvider<List<Map<String,dynamic>>>((ref) async {

  final controller =
  ref.read(bookmarkControllerProvider.notifier);

  return await controller.getBookmarks();
});


