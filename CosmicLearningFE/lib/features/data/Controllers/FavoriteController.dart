import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cosmic_learning/features/data/Repositories/favoriteRepository/favoriteRepository.dart';

class FavoriteController extends StateNotifier<String> {
  final favoriteRepository repository;

  FavoriteController(this.repository) : super('');

  Future<bool> addFavorites(String planetName) async {
    return await repository.repoAddFavorite(planetName);
  }

  Future<List<String>> getFavoriteModels() async {
    return await repository.repoGetFavorites();
  }

  Future<bool> removeFavorite(String planetName) async {
    return await repository.repoDeleteFavorite(planetName);
  }
}
