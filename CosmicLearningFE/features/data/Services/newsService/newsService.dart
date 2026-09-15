import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Presentation/Screens/NewsAndFacts/NewArticle.dart';

class NewsService {

  Future<List<NewsArticle>> fetchArticles(String category) async {

    String url;

    if (category == "human") {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";
    }
    else if (category == "earth") {
      url = "https://api.nasa.gov/planetary/earth/assets?lon=0&lat=0&date=2023-01-01&api_key=DEMO_KEY";
    }
    else if (category == "solar") {
      url = "https://api.nasa.gov/planetary/apod?count=10&api_key=DEMO_KEY";
    }
    else {
      url = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      if(category == "human"){
        return (data['results'] as List)
            .map((e) => NewsArticle.fromJson(e))
            .toList();
      }
      if(data is List){
        return data.map((e) => NewsArticle.fromJson(e)).toList();
      }

      return [];
    }

    throw Exception("Failed to load articles");
  }
}