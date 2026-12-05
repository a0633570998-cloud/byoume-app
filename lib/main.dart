import 'package:flutter/material.dart';

void main() {
  runApp(const ByoumeApp());
}

class ByoumeApp extends StatelessWidget {
  const ByoumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Byoume',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF7B61FF),
        scaffoldBackgroundColor: const Color(0xFF121212),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    HomeScreen(),
    ExploreScreen(),
    GameHubScreen(),
    BattlePassScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'หน้าแรก'),
          NavigationDestination(icon: Icon(Icons.explore), label: 'ค้นพบ'),
          NavigationDestination(icon: Icon(Icons.videogame_asset), label: 'เล่นเกม'),
          NavigationDestination(icon: Icon(Icons.shield), label: 'แบตเทิลพาส'),
          NavigationDestination(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('🏠 หน้าแรก — Byoume', style: TextStyle(fontSize: 20))),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('📚 ค้นพบ — อนิเมะ มังงะ', style: TextStyle(fontSize: 20))),
    );
  }
}

class GameHubScreen extends StatelessWidget {
  const GameHubScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('🐯 เสือสมิง กับ อังกอร์', style: TextStyle(fontSize: 20))),
    );
  }
}

class BattlePassScreen extends StatelessWidget {
  const BattlePassScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('⚔️ แบตเทิลพาส', style: TextStyle(fontSize: 20))),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('👤 โปรไฟล์', style: TextStyle(fontSize: 20))),
    );
  }
}
