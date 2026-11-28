import '../../Services/planetService/PlanetService.dart';

class favoriteRepository {
  final PlanetFavoriteService service;

  favoriteRepository(this.service);

  Future<bool> repoAddFavorite(String planetName) async {
    return await service.saveFavorite(planetName);
  }

  Future<List<String>> repoGetFavorites() async {
    return await service.getFavorites();
  }

  Future<bool> repoDeleteFavorite(String planetName) async {
    return await service.deleteFavorite(planetName);
  }
}
