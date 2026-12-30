
import 'screens/stroke_analysis_screen.dart';
import 'screens/movement_lab_screen.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/serve_lab_screen.dart';
import 'screens/training_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TennisIQApp());
}

class TennisIQApp extends StatelessWidget {
  const TennisIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFC8F169);

    return MaterialApp(
      title: 'Tennis IQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A1511),
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
          surface: const Color(0xFF12221B),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A1511),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;

  late final List<Widget> pages = [
    HomeScreen(
      onOpenServeLab: () {
        setState(() {
          index = 1;
        });
      },
    ),
    const ServeLabScreen(),
    const TrainingScreen(),
    const StatisticsScreen(),
    const ProfileScreen(),
  ];

  final titles = const [
    'Tennis IQ',
    'Serve Lab',
    'Training',
    'Statistics',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.sports_tennis,
              color: Color(0xFFC8F169),
            ),
            const SizedBox(width: 9),
            Text(
              titles[index],
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: index,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF12221B),
        indicatorColor: const Color(0xFFC8F169),
        selectedIndex: index,
        onDestinationSelected: (value) {
          setState(() {
            index = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.videocam_outlined),
            selectedIcon: Icon(Icons.videocam),
            label: 'Analyze',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            label: 'Training',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
