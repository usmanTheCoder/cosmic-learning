import 'dart:convert';
import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:http/http.dart' as http;

class PlanetFavoriteService {

   Future<http.Response> saveFavorite(String planetName) async {

    final url = Uri.parse("http://localhost:8080/api/favorites/${Identification.uId}");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "planetName": planetName
      }),
    );

    return response;

  }
  Future<List<String>> getFavorites() async {

     final url = Uri.parse("http://localhost:8080/favorites/get/${Identification.uId}");
     final response = await http.get(
       url
     );

     if(response.statusCode == 200){
       final data = jsonDecode(response.body);

       return List<String>.from(
         data.where((e) => e['planetName'] != null).map((e) => e['planetName'] as String)
       );

     }else{

       throw Exception("Error getting data");
     }

  }


   final String baseUrl = "http://localhost:8080";

   Future<http.Response> deleteFavorite(String planetName) async {

     final response = await http.delete(
       Uri.parse("http://localhost:8080/deleteFavorites/$planetName/${Identification.uId}"),
     );

     return response;
   }
}