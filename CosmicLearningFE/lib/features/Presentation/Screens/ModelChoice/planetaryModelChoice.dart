import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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

  final solarTitles = [
    'The Sun', 'Earth', 'Mercury', 'Venus',
    'Jupiter', 'Saturn', 'Neptune', 'Mars', 'Uranus', 'Pluto',
  ];
  final solarSubtitles = [
    'G-type main sequence star', 'Rocky planet with life', 'Small rocky planet', 'Hottest planet',
    'Gas giant', 'Gas giant with rings', 'Ice giant', 'Red planet', 'Ice giant', 'Dwarf planet',
  ];
  final solarModelPaths = [
    'assets/models/sun.glb',     'assets/models/earth.glb',
    'assets/models/mercury.glb', 'assets/models/venuse.glb',
    'assets/models/jupiter.glb', 'assets/models/saturn.glb',
    'assets/models/neptune.glb', 'assets/models/mars.glb',
    'assets/models/uranus.glb',  'assets/models/pluto.glb',
  ];

  final deepTitles    = ['Neutron Star', 'Protostar', 'Nebula'];
  final deepSubtitles = ['Ultra-dense stellar remnant', 'Forming young star', 'Cloud of gas and dust'];
  final deepModelPaths = [
    'assets/models/neutronstar.glb',
    'assets/models/protostar.glb',
    'assets/models/nebula.glb',
  ];

  final tabs = ['Solar System', 'Deep Space'];

  // ── Planet colour palette ────────────────────────────────────────────────
  static const Map<String, Color> _planetColors = {
    'sun':         Color(0xFFFDB813),
    'earth':       Color(0xFF1A6BBF),
    'mercury':     Color(0xFF8C8C8C),
    'venuse':      Color(0xFFE8C88A),
    'jupiter':     Color(0xFFC88B4A),
    'saturn':      Color(0xFFE4D5A6),
    'neptune':     Color(0xFF2244CC),
    'mars':        Color(0xFFC1440E),
    'uranus':      Color(0xFF7DE8E8),
    'pluto':       Color(0xFFB0A090),
    'neutronstar': Color(0xFF88CCFF),
    'protostar':   Color(0xFFFF6633),
    'nebula':      Color(0xFF8822CC),
  };

  static const Map<String, IconData> _planetIcons = {
    'sun':         Icons.wb_sunny,
    'earth':       Icons.public,
    'mercury':     Icons.circle,
    'venuse':      Icons.circle,
    'jupiter':     Icons.radio_button_unchecked,
    'saturn':      Icons.radio_button_unchecked,
    'neptune':     Icons.water,
    'mars':        Icons.circle,
    'uranus':      Icons.circle,
    'pluto':       Icons.circle,
    'neutronstar': Icons.star,
    'protostar':   Icons.flare,
    'nebula':      Icons.cloud,
  };

  String _keyFromPath(String modelPath) {
    return modelPath.split('/').last.replaceAll('.glb', '').toLowerCase();
  }

  // Maps model key → asset image filename (some have different names)
  static const Map<String, String> _planetImages = {
    'nebula': 'nebula2.png',
  };

  Widget _planetAvatar(String modelPath) {
    final key      = _keyFromPath(modelPath);
    final color    = _planetColors[key] ?? Colors.blueGrey;
    final icon     = _planetIcons[key]  ?? Icons.circle;
    final fileName = _planetImages[key] ?? '$key.png';

    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.3),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.5), blurRadius: 10, spreadRadius: 1),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/$fileName',
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color.withOpacity(0.9), color.withOpacity(0.4)],
              center: const Alignment(-0.3, -0.3),
            ),
          ),
          child: Icon(icon, color: Colors.white.withOpacity(0.9), size: 26),
        ),
      ),
    );
  }

  void choosePage(int index) {
    setState(() => currentIndex = index);
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutQuart,
    );
  }

  Widget _buildCard({
    required int index,
    required String title,
    required String subtitle,
    required String modelPath,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProviderScope(child: ThreeDSimulations(modelPath: modelPath)),
          ),
        );
      },
      onTapDown: (_) => setState(() { scaling = 0.93; selection = index; }),
      onTapUp:   (_) => setState(() { scaling = 1.0;  selection = -1; }),
      onTapCancel: () => setState(() { scaling = 1.0; selection = -1; }),
      child: AnimatedScale(
        scale: selection == index ? scaling : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withOpacity(0.06),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4)),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: _planetAvatar(modelPath),
            title: Text(
              title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              subtitle,
              style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 13),
            ),
            trailing: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.view_in_ar, color: Colors.white70, size: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListView(List<String> titles, List<String> subtitles, List<String> modelPaths) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 20),
      itemCount: titles.length,
      itemBuilder: (context, index) => _buildCard(
        index: index,
        title: titles[index],
        subtitle: subtitles[index],
        modelPath: modelPaths[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          '3D Simulations',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A0E1A), Color(0xFF1A0A2E), Color(0xFF0D1B2A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),

              // Tab bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  children: List.generate(2, (index) {
                    final selected = currentIndex == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => choosePage(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            gradient: selected
                                ? const LinearGradient(
                                    colors: [Color(0xFF4FC3F7), Color(0xFF7C4DFF)],
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Text(
                            tabs[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: selected ? Colors.white : Colors.white54,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (i) => setState(() => currentIndex = i),
                  children: [
                    _buildListView(solarTitles, solarSubtitles, solarModelPaths),
                    _buildListView(deepTitles, deepSubtitles, deepModelPaths),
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
