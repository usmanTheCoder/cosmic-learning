

import 'package:cosmic_learning/features/data/Repositories/favoriteRepository/favoriteRepository.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class FavoriteController extends StateNotifier<String> {


  final favoriteRepository repository;

  FavoriteController(this.repository) : super('');


  Future<http.Response> addFavorites(String planetName) async{

    return await repository.repoAddFavorite(planetName);

  }

  Future<List<String>> getFavoriteModels() async {

    return await repository.repoGetFavorites();

  }

  Future<http.Response> removeFavorite(String planetName) async {

    return await repository.repoDeleteFavorite(planetName);

  }

}