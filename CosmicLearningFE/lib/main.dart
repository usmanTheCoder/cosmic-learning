import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as provider_pkg;
import 'package:firebase_core/firebase_core.dart';
import 'features/Presentation/Screens/AI/AskAI.dart';
import 'features/Presentation/Screens/DashBoard/MainWindow.dart';
import 'features/Presentation/Screens/ExploreCosmos/explore_cosmos_page.dart';
import 'features/Presentation/Screens/ModelChoice/favoriteModels.dart';
import 'features/Presentation/Screens/ModelChoice/planetaryModelChoice.dart';
import 'features/Presentation/Screens/NewsAndFacts/BookmarksPage.dart';
import 'features/Presentation/Screens/NewsAndFacts/NewsPage.dart';
import 'features/Presentation/Screens/profile/profile.dart';
import 'features/Presentation/Screens/settings/settings.dart';
import 'features/data/models/profileModel/UserIdentification.dart';
import 'gemini_provider.dart';
import 'features/Authentication/SignInPage.dart';
import 'features/Authentication/SignUpPage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase config not set up — AI history saving will be skipped
  }

  const apiKey = 'AIzaSyDNEI0ioZcVYqxUXiSY6d4gUxEm-0VzBaU';

  if (apiKey.isEmpty) {
    debugPrint('ERROR: GEMINI_API_KEY not set.');
  }

  runApp(
    provider_pkg.ChangeNotifierProvider(
      create: (_) => GeminiProvider(apiKey),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  late final GoRouter router = GoRouter(
    initialLocation: '/SignIn',
    routes: [
      GoRoute(path: '/SignIn', builder: (context, state) => SignIn()),
      GoRoute(path: '/dashboard', builder: (context, state) => Dashboard()),
      GoRoute(path: '/SignUp', builder: (context, state) => SignUpPage()),
      GoRoute(
        path: '/3DSimulations',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: ModelChoice(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.easeInOut));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/bookmarks',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ProviderScope(child: BookmarksPage()),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.ease));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),

      GoRoute(path: '/AskAI', builder: (context, state) => AiIntegration()),

      // GoRoute(
      //     path: '/historypage',
      // builder: (context, state) => GeminiHistoryPage()
      // ),
      GoRoute(
        path: '/News',
        builder: (context, state) => ProviderScope(child: NewsPage()),
      ),

      GoRoute(
        path: '/exploreCosmosPage',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: ExploreCosmosPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.ease));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/favorites',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: ProviderScope(child: FavoritePage()),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.ease));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: UserProfilePage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.ease;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: curve));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => SettingsPage(userId: Identification.uId ?? 0),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
