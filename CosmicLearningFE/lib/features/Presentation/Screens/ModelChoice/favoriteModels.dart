import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../Providers/planetProviders/planetProvider.dart';
import 'Simulations.dart';

class FavoritePage extends ConsumerStatefulWidget {
  const FavoritePage({super.key});

  @override
  FavoritePageState createState() => FavoritePageState();
}

class FavoritePageState extends ConsumerState<FavoritePage> {

  double scaling = 1.0;
  int selection = -1;

  Widget buildAnimatedCard({
    required int index,
    required String title,
    required String image,
    required String modelPath,
  }) {

    return GestureDetector(

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProviderScope(
              child: ThreeDSimulations(
                modelPath: modelPath,
              ),
            ),
          ),
        );
      },

      child: AnimatedScale(
        scale: selection == index ? scaling : 1.0,
        duration: const Duration(milliseconds: 150),

        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [
                Colors.deepPurple,
                Colors.blueAccent,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: ListTile(

            leading: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(image),
            ),

            title: Text(
              title.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [

                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.white),
                  onPressed: () async {

                  final response = await ref
                        .read(favoriteControllerProvider.notifier)
                        .removeFavorite(title);


                    if(response.statusCode == 200){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("favorite deleted"))
                      );
                    }else{

                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("error deleting favorite"))
                      );

                    }
                    ref.invalidate(favoriteProvider);



                  },
                ),

                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final favoritesAsync = ref.watch(favoriteProvider);

    return favoritesAsync.when(

      data: (data) {

        if (data.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: const Center(
              child: Text(
                "No favorite planets yet",
                style: TextStyle(fontSize: 18),
              ),
            ),
          );
        }

        return Scaffold(
          extendBodyBehindAppBar: true,

          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: const Icon(
                Icons.arrow_back,
                size: 24,
                color: Colors.white,
              ),
            ),
            title: const Text(
              "Favorite Planets",
              style: TextStyle(color: Colors.white),
            ),
          ),

          body: Container(

            width: double.infinity,
            height: double.infinity,

            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.withOpacity(0.6),
                  Colors.purple.withOpacity(0.4),
                  Colors.black.withOpacity(0.5),
                ],
              ),
            ),

            child: ListView.builder(

              itemCount: data.length,

              itemBuilder: (context, index) {

                final planetName = data[index];

                return buildAnimatedCard(
                  index: index,
                  title: planetName,

                  image: "assets/images/$planetName.png",

                  modelPath: "assets/models/$planetName.glb",
                );
              },
            ),
          ),
        );
      },

      loading: () {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },

      error: (error, stackTrace) {
        return Scaffold(
          body: Center(
            child: Text(
              "Error: $error",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        );
      },
    );
  }
}