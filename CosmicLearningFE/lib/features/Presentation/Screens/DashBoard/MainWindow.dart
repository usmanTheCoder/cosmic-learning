import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../Authentication/SignInPage.dart';
import '../NewsAndFacts/BookmarksPage.dart';
import '../profile/profile.dart';
import '../settings/settings.dart';


class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MainWindow();
  }
}

class MainWindow extends StatefulWidget {
  @override
  State<MainWindow> createState() => _MainWindowState();
}

class _MainWindowState extends State<MainWindow> {
  int _currentIndex = 0;
  late PageController _pageController;
  final GlobalKey<_MainGridPageState> mainGridKey = GlobalKey<_MainGridPageState>();

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void _onNavBarTapped(int index) {
    setState(() {
      _currentIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void _changeTheme() {
    if (_currentIndex == 0) {
      mainGridKey.currentState?.changeBackground();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      drawer: Drawer(
        backgroundColor: const Color(0xFF0D1B2A),
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A0A2E), Color(0xFF0D1B2A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.rocket_launch, color: Colors.white, size: 32),
                  SizedBox(height: 8),
                  Text(
                    "Cosmic Learning",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white70),
              title: const Text("Notifications", style: TextStyle(color: Colors.white70)),
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white70),
              title: const Text("Settings", style: TextStyle(color: Colors.white70)),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white70),
              title: const Text("Log Out", style: TextStyle(color: Colors.white70)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignIn()),
                );
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              MainGridPage(key: mainGridKey),
              ProviderScope(child: BookmarksPage()),
              ProviderScope(child: UserProfilePage()),
              ProviderScope(child: SettingsPage(userId: Identification.uId ?? '')),
            ],
          ),
          if (_currentIndex == 0)
            Positioned(
              bottom: 110,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: const Color(0xFF4FC3F7),
                onPressed: _changeTheme,
                child: const Icon(Icons.palette, color: Colors.white),
              ),
            ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: Colors.transparent,
        color: const Color(0xFF1A0A2E),
        buttonBackgroundColor: const Color(0xFF4FC3F7),
        index: _currentIndex,
        items: const [
          Icon(Icons.home, size: 28, color: Colors.white),
          Icon(Icons.bookmark, size: 28, color: Colors.white),
          Icon(Icons.person, size: 28, color: Colors.white),
          Icon(Icons.settings, size: 28, color: Colors.white),
        ],
        onTap: _onNavBarTapped,
      ),
    );
  }
}

class MainGridPage extends StatefulWidget {
  const MainGridPage({super.key});
  @override
  State<MainGridPage> createState() => _MainGridPageState();
}

class _MainGridPageState extends State<MainGridPage> {
  final List<List<Color>> backgroundThemes = [
    [const Color(0xFF0A0E1A), const Color(0xFF1A0A2E), const Color(0xFF0D1B2A)],
    [const Color(0xFF000814), const Color(0xFF001D3D), const Color(0xFF003566)],
    [const Color(0xFF0D0019), const Color(0xFF2D004D), const Color(0xFF190033)],
    [const Color(0xFF001A1A), const Color(0xFF004040), const Color(0xFF002929)],
  ];

  int _themeIndex = 0;
  double scale = 1.0;
  int isSelected = -1;

  final List<Widget> iconsList = const [
    Icon(Icons.public_sharp, size: 36, color: Colors.white),
    Icon(Icons.newspaper, size: 36, color: Colors.white),
    Icon(Icons.rocket_launch, size: 36, color: Colors.white),
    FaIcon(FontAwesomeIcons.robot, size: 34, color: Colors.white),
  ];

  final List<String> textList = const [
    "3D Simulations",
    "Space News",
    "Astronomy",
    "Ask AI",
  ];

  final List<String> descriptionList = const [
    "Explore 3D planetary models",
    "Latest space & astronomy news",
    "Journey through the cosmos",
    "Chat with AI about space",
  ];

  final List<List<Color>> cardGradients = const [
    [Color(0xFF4A1FA8), Color(0xFF1565C0)],
    [Color(0xFF1A237E), Color(0xFF283593)],
    [Color(0xFF880E4F), Color(0xFF4A148C)],
    [Color(0xFF006064), Color(0xFF004D40)],
  ];

  void changeBackground() {
    setState(() {
      _themeIndex = (_themeIndex + 1) % backgroundThemes.length;
    });
  }

  Widget builtAnimatedGridItem(int index, Widget child) {
    final offsets = const [
      Offset(-1, -1),
      Offset(1, -1),
      Offset(-1, 1),
      Offset(1, 1),
    ];

    return TweenAnimationBuilder(
      tween: Tween<Offset>(begin: offsets[index], end: Offset.zero),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, childWidget) {
        return Transform.translate(
          offset: Offset(value.dx * 150, value.dy * 150),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: (value == Offset.zero) ? 1 : 0.7,
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = backgroundThemes[_themeIndex];
    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: theme,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
                builder: (context) {
                  return IconButton(
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    icon: const Icon(Icons.menu, size: 25, color: Colors.white),
                  );
                },
              ),
              const Text(
                "Cosmic Learning",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search_sharp, size: 25, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome, Explorer",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "What will you discover today?",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.60),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              physics: const BouncingScrollPhysics(),
              itemCount: iconsList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 1.9,
              ),
              itemBuilder: (context, index) {
                return builtAnimatedGridItem(
                  index,
                  GestureDetector(
                    onTap: () {
                      if (index == 0) context.push('/3DSimulations');
                      if (index == 1) context.go('/News');
                      if (index == 2) context.push('/exploreCosmosPage');
                      if (index == 3) context.go('/AskAI');
                    },
                    onTapDown: (_) {
                      setState(() {
                        scale = 0.95;
                        isSelected = index;
                      });
                    },
                    onTapUp: (_) {
                      setState(() {
                        scale = 1.0;
                        isSelected = -1;
                      });
                    },
                    onTapCancel: () {
                      setState(() {
                        scale = 1.0;
                        isSelected = -1;
                      });
                    },
                    child: AnimatedScale(
                      scale: isSelected == index ? scale : 1.0,
                      duration: const Duration(milliseconds: 150),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: isSelected == index
                              ? LinearGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.12),
                                    Colors.white.withOpacity(0.06),
                                  ],
                                )
                              : LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: cardGradients[index],
                                ),
                          boxShadow: isSelected == index
                              ? []
                              : [
                                  BoxShadow(
                                    color: cardGradients[index][0].withOpacity(0.5),
                                    blurRadius: 14,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.12),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            iconsList[index],
                            const SizedBox(height: 10),
                            Text(
                              textList[index],
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 5),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                descriptionList[index],
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white.withOpacity(0.65),
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
