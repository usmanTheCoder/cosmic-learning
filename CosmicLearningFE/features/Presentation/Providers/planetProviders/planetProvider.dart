import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

import '../../../data/Controllers/FavoriteController.dart';
import '../../../data/Repositories/favoriteRepository/favoriteRepository.dart';
import '../../../data/Services/planetService/PlanetService.dart';


final planetServiceProvider = Provider(
      (ref) => PlanetFavoriteService(),
);


final planetRepositoryProvider = Provider(
      (ref) => favoriteRepository(
    ref.read(planetServiceProvider),
  ),
);


final favoriteControllerProvider =
StateNotifierProvider<FavoriteController, String>(
      (ref) => FavoriteController(
    ref.read(planetRepositoryProvider),
  ),
);


final favoriteProvider = FutureProvider<List<String>>((ref) async {

  final controller = ref.read(favoriteControllerProvider.notifier);

  return await controller.getFavoriteModels();

});