import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../DashBoard/MainWindow.dart';
import 'Simulations.dart';

class ModelChoice extends StatefulWidget {
  @override
  _ModelChoiceState createState() => _ModelChoiceState();
}

class _ModelChoiceState extends State<ModelChoice> {
  int currentIndex = 0;
  int selection = -1;
  double scaling = 1.0;

  PageController pageController = PageController();

  final solarAvatars = [
    "assets/images/sun.png",
    "assets/images/earth.png",
    "assets/images/mercury.png",
    "assets/images/venuse.png",
    "assets/images/jupiter.png",
    "assets/images/saturn.png",
    "assets/images/neptune.png",
    "assets/images/mars.png",
    "assets/images/uranus.png",
    "assets/images/pluto.png",
  ];

  final solarTitles = [
    "The Sun",
    "Earth",
    "Mercury",
    "Venus",
    "Jupiter",
    "Saturn",
    "Neptune",
    "Mars",
    "Uranus",
    "Pluto"
  ];

  final solarSubtitles = [
    "G-type main sequence star",
    "Rocky planet with life",
    "Small rocky planet",
    "Hottest planet",
    "Gas giant",
    "Gas giant with rings",
    "Ice giant",
    "Red planet",
    "Ice giant",
    "Dwarf planet"
  ];

  final solarModelPaths = [
    "assets/models/sun.glb",
    "assets/models/earth.glb",
    "assets/models/mercury.glb",
    "assets/models/venuse.glb",
    "assets/models/jupiter.glb",
    "assets/models/saturn.glb",
    "assets/models/neptune.glb",
    "assets/models/mars.glb",
    "assets/models/uranus.glb",
    "assets/models/pluto.glb",
  ];

  final deepAvatars = [
    "assets/images/neutronstar.png",
    "assets/images/protostar.png",
    "assets/images/nebula2.png",
  ];

  final deepTitles = [
    "Neutron Star",
    "Protostar",
    "Nebula",
  ];

  final deepSubtitles = [
    "Ultra-dense stellar remnant",
    "Forming young star",
    "Cloud of gas and dust",
  ];

  final deepModelPaths = [
    "assets/models/neutronstar.glb",
    "assets/models/protostar.glb",
    "assets/models/nebula.glb",
  ];

  final tabs = ["Solar System", "Deep Space"];

  void choosePage(int index) {
    setState(() => currentIndex = index);
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutQuart,
    );
  }

  Widget topTabs(int index) {
    return GestureDetector(
      onTap: () => choosePage(index),
      child: Text(
        tabs[index],
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildAnimatedCard({
    required int index,
    required String title,
    required String subtitle,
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
            )

          ),
        );
      },
      onTapDown: (_) {
        setState(() {
          scaling = 0.9;
          selection = index;
        });
      },
      onTapUp: (_) {
        setState(() {
          scaling = 1.0;
          selection = -1;
        });
      },
      onTapCancel: () {
        setState(() {
          scaling = 1.0;
          selection = -1;
        });
      },
      child: AnimatedScale(
        scale: selection == index ? scaling : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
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
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(image),
            ),
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }


  Widget buildListView(List<String> titles, List<String> subtitles,
      List<String> images, List<String> modelPaths) {
    return ListView.separated(

      itemCount: titles.length,
      separatorBuilder: (_, __) => const Divider(height: 10, thickness: 3),
      itemBuilder: (context, index) {
        return Container(

          child: buildAnimatedCard(
            index: index,
            title: titles[index],
            subtitle: subtitles[index],
            image: images[index],
            modelPath: modelPaths[index],
          ),
        );
      },
    );
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: const Text(
          "Choose Model",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23,
              color: Colors.white),
        ),
        centerTitle: true,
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

        child: SafeArea(
          child: Column(
            children: [

              const SizedBox(height: 10),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(2, (index) {
                    bool selected = currentIndex == index;

                    return GestureDetector(
                      onTap: () => choosePage(index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 25, vertical: 10),
                        decoration: BoxDecoration(
                          color: selected ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: selected ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) =>
                      setState(() => currentIndex = index),
                  children: [
                    buildListView(
                        solarTitles, solarSubtitles, solarAvatars, solarModelPaths),
                    buildListView(
                        deepTitles, deepSubtitles, deepAvatars, deepModelPaths),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
