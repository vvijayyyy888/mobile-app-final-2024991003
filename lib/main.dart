import 'package:flutter/material.dart';

import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';

void main() {
  runApp(const SpoonfulApp());
}

class SpoonfulApp extends StatelessWidget {
  const SpoonfulApp({super.key});

  // My own color theme. Change the seed color to restyle the whole app.
  static const Color seedColor = Colors.teal;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spoonful',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

/// Holds the bottom navigation bar and switches between the three tabs.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // A new screen is built each time a tab is chosen, so the
    // Favorites list reloads every time you open that tab.
    final Widget body;
    if (_currentIndex == 0) {
      body = const HomeScreen();
    } else if (_currentIndex == 1) {
      body = const SearchScreen();
    } else {
      body = const FavoritesScreen();
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}
