import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/profileModel/UserIdentification.dart';

class BookmarkService {

  final String baseUrl = "http://10.0.2.2:8080";

  Future<List<Map<String,dynamic>>> fetchBookmarks() async {

    final response =
    await http.get(Uri.parse("http://10.0.2.2:8080/fetchBookmarks/${Identification.uId}"));

    final List<dynamic> decoded = jsonDecode(response.body);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();

  }

  Future<http.Response> deleteBookmark(int articleId) async {


    return await http.delete(
      Uri.parse("http://10.0.2.2:8080/deleteBookmark/$articleId/${Identification.uId}"),
    );
  }
}