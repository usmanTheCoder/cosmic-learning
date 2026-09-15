import 'dart:convert';
import 'package:http/http.dart' as http;

class YoutubeApiService {
  static const String _apiKey = "AIzaSyBoHBlQREjHcN8ih0_CkZtyxg_TUHsS8ek";
  static const String _baseUrl = "https://www.googleapis.com/youtube/v3/search";

  static Future<List<Map<String, String>>> fetchVideos({
    required String query,
    int maxResults = 10,
  }) async {
    final url = Uri.parse(
      "$_baseUrl?part=snippet&q=$query&type=video&maxResults=$maxResults&key=$_apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load YouTube videos: ${response.body}");
    }

    final data = json.decode(response.body);

    final List<Map<String, String>> videos = [];
    for (var item in data['items']) {
      if (item['id']['videoId'] == null) continue;

      String thumbnailUrl = "";
      try {
        thumbnailUrl = item['snippet']['thumbnails']['medium']['url'] ?? "";
      } catch (_) {}

      videos.add({
        "videoId": item['id']['videoId'],
        "title": item['snippet']['title'] ?? "",
        "thumbnail": thumbnailUrl,
      });
    }

    print("Fetched ${videos.length} videos for query '$query'");
    return videos;
  }
}
