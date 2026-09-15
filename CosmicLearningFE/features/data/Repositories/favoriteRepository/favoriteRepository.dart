
import 'package:http/http.dart' as http;
import '../../Services/planetService/PlanetService.dart';

class favoriteRepository{

  final PlanetFavoriteService service;

  favoriteRepository(this.service);

  Future<http.Response> repoAddFavorite(String planetName) async {

   return await service.saveFavorite(planetName);

  }

  Future<List<String>> repoGetFavorites() async {


    return await service.getFavorites();

  }


  Future<http.Response> repoDeleteFavorite(String planetName) async {

    return await service.deleteFavorite(planetName);

  }

}