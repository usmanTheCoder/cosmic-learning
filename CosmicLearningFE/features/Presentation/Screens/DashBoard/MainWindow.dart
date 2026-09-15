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
        child: ListView(
          children: [
            const DrawerHeader(child: Text("Details")),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notifications"),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignIn()));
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
              ProviderScope(child: BookmarksPage()) ,
              ProviderScope(child: UserProfilePage()),
              ProviderScope(child: SettingsPage(userId: Identification.uId!,)),
            ],
          ),
          if (_currentIndex == 0)
            Positioned(
              bottom: 110,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: Colors.blue,
                onPressed: _changeTheme,
                child: const Icon(Icons.palette, color: Colors.white),
              ),
            ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        height: 75,
        backgroundColor: Colors.transparent,
        color: Colors.blue,
        buttonBackgroundColor: Colors.blue,
        index: _currentIndex,
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.bookmark, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
          Icon(Icons.settings, size: 30, color: Colors.white),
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
  final List<String> backgroundImages = [
    'assets/images/nebula.jpg',
    'assets/images/stars2jpg.jpg',
    'assets/images/stars3.webp',
    'assets/images/stars.jpg',
  ];

  late String backgroundImage;
  double scale = 1.0;
  int isSelected = -1;

  final iconsList = [
    Icon(Icons.public_sharp, size: 35, color: Colors.white),
    Icon(Icons.newspaper, size: 35, color: Colors.white),
    Icon(Icons.rocket_launch, size: 35, color: Colors.white),
    Icon(FontAwesomeIcons.robot, size: 35, color: Colors.white),
  ];

  final textList = [
    "3D Simulations",
    "Space News",
    "Astronomy & Space",
    "Ask AI",
  ];

  @override
  void initState() {
    super.initState();
    backgroundImage = backgroundImages[0];
  }

  void changeBackground() {
    setState(() {
      int currentIndex = backgroundImages.indexOf(backgroundImage);
      int nextIndex = (currentIndex + 1) % backgroundImages.length;
      backgroundImage = backgroundImages[nextIndex];
    });
  }

  Widget builtAnimatedGridItem(int index, Widget child) {
    final offsets = [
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
    return Stack(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 800),
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: Container(
            key: ValueKey(backgroundImage),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(backgroundImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Container(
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
          child: Column(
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
                      fontSize: 25,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search_sharp, size: 25, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(height: 60,),
              SizedBox(
                height: 400,
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: iconsList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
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
                            scale = 0.9;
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
                          duration: const Duration(milliseconds: 200),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            decoration: BoxDecoration(
                              gradient: isSelected == index
                                  ? LinearGradient(colors: [
                                Colors.blue.withOpacity(0.6),
                                Colors.purple.withOpacity(0.4),
                                Colors.black.withOpacity(0.5),
                              ])
                                  : LinearGradient(colors: [Colors.deepPurple, Colors.blueAccent]),
                              boxShadow: isSelected == index
                                  ? []
                                  : [BoxShadow(color: Colors.blue.shade300, blurRadius: 12, spreadRadius: 2)],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                iconsList[index],
                                const SizedBox(height: 12),
                                Text(
                                  textList[index],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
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
        ),
      ],
    );
  }
}

class DummyPage extends StatelessWidget {
  final String title;
  const DummyPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    );
  }
}
