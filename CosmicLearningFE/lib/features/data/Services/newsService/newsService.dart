import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../../Presentation/Screens/NewsAndFacts/NewArticle.dart';

class NewsService {

  Future<List<NewsArticle>> fetchArticles(String category) async {
    String url;

    if (category == "human") {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20&search=astronaut";
    } else if (category == "earth") {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20&search=earth";
    } else if (category == "solar") {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20&search=mars";
    } else {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      try {
        return (data['results'] as List)
            .map((e) => NewsArticle.fromJson(e))
            .toList();
      } catch (e) {
        debugPrint('Error parsing articles: $e');
      }
      return [];
    }

    throw Exception("Failed to load articles: ${response.statusCode}");
  }
}