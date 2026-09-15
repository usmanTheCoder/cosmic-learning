import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:playx_3d_scene/playx_3d_scene.dart';

import '../../../data/Services/planetService/PlanetService.dart';
import '../../Providers/planetProviders/planetProvider.dart';

class ThreeDSimulations extends ConsumerStatefulWidget {
  final String modelPath;

  const ThreeDSimulations({
    super.key,
    required this.modelPath,
  });

  @override
  ConsumerState<ThreeDSimulations> createState() => _ThreeDSimulationsState();
}

class _ThreeDSimulationsState extends ConsumerState<ThreeDSimulations> {

  double latitude = 0;
  double longitude = 0;

  bool favoriteClicked = false;
  final Map<String, Map<String, dynamic>> planetData = {
    "sun": {
      "mass": "1.989 × 10^30",
      "gravity": "274",
      "rotationSpeed": "1997"
    },
    "mercury": {
      "mass": "3.301 × 10^23",
      "gravity": "3.7",
      "rotationSpeed": "10.83"
    },
    "venuse": {
      "mass": "4.867 × 10^24",
      "gravity": "8.87",
      "rotationSpeed": "6.52"
    },
    "earth": {
      "mass": "5.972 × 10^24",
      "gravity": "9.81",
      "rotationSpeed": "1670"
    },
    "mars": {
      "mass": "6.417 × 10^23",
      "gravity": "3.71",
      "rotationSpeed": "868"
    },
    "jupiter": {
      "mass": "1.898 × 10^27",
      "gravity": "24.79",
      "rotationSpeed": "45000"
    },
    "saturn": {
      "mass": "5.683 × 10^26",
      "gravity": "10.44",
      "rotationSpeed": "35500"
    },
    "uranus": {
      "mass": "8.681 × 10^25",
      "gravity": "8.69",
      "rotationSpeed": "9320"
    },
    "neptune": {
      "mass": "1.024 × 10^26",
      "gravity": "11.15",
      "rotationSpeed": "9650"
    },
    "pluto": {
      "mass": "1.309 × 10^22",
      "gravity": "0.62",
      "rotationSpeed": "47"
    }
  };

  bool get isSolarSystem {
    final planetName = extractPlanetName();
    return planetData.containsKey(planetName);
  }

  String extractPlanetName() {
    final name = widget.modelPath
        .split("/")
        .last
        .replaceAll(".glb", "")
        .replaceAll("_model", "")
        .toLowerCase();


    return name;
  }

  Widget buildPlanetView() {
    return GestureDetector(
      onPanUpdate: (details) {

        if (!isSolarSystem) return;

        setState(() {

          longitude += details.delta.dx * 0.5;
          latitude -= details.delta.dy * 0.5;

          latitude = latitude.clamp(-90, 90);

          if (longitude > 180) longitude = -180;
          if (longitude < -180) longitude = 180;

        });
      },
      child: Playx3dScene(
        key: ValueKey(widget.modelPath),
        model: GlbModel.asset(
          widget.modelPath,
          animation: PlayxAnimation.byIndex(0, autoPlay: true),
          scale: 2.0,
          centerPosition: PlayxPosition(x: 0, y: 0, z: -8),
        ),
      ),
    );
  }

  Widget buildPlanetInfo() {

    final planetName = extractPlanetName();
    final data = planetData[planetName];


    if (data == null) return const SizedBox();

    return Positioned(
      bottom: 40,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              planetName.toUpperCase(),
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Latitude: ${latitude.toStringAsFixed(2)}°",
              style: const TextStyle(color: Colors.white),
            ),

            Text(
              "Longitude: ${longitude.toStringAsFixed(2)}°",
              style: const TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 10),

            Text(
              "Mass: ${data["mass"]} kg",
              style: const TextStyle(color: Colors.white),
            ),

            Text(
              "Gravity: ${data["gravity"]} m/s²",
              style: const TextStyle(color: Colors.white),
            ),

            Text(
              "Rotation Speed: ${data["rotationSpeed"]} km/h",
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [

          Positioned.fill(child: buildPlanetView()),

          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Positioned(
            top: 40,
            right: 10,
            child: IconButton(
              icon: Icon(
                favoriteClicked ? Icons.favorite :Icons.favorite_border,
                color: Colors.red,
                size: 30,
              ),
              onPressed: () async {

                setState(() {
                  favoriteClicked = true;
                });

                final planetName = extractPlanetName();

                final response = await ref.read(favoriteControllerProvider.notifier)
                    .addFavorites(planetName);

                if(response.statusCode == 200){

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("$planetName added to favorites"),
                    ),
                  );

                }else if(response.statusCode == 409){

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Already bookmarked⚠️⚠️"),
                    ),
                  );

                }else{

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Error adding bookmark ${response.statusCode}"),
                    ),
                  );

                }

              },
            ),
          ),

          if (isSolarSystem) buildPlanetInfo(),
        ],
      ),
    );
  }
}