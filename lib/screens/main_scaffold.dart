import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/explore_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/workout_plans_screen.dart';
import '../widgets/bottom_nav.dart';

class MainScaffold extends StatefulWidget {
  final int initialTab;

  const MainScaffold({super.key, this.initialTab = 0});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab;
  }

  final List<Widget> _screens = const [
    HomeScreen(),
    ProgressScreen(),
    WorkoutPlansScreen(), // center + button
    ExploreScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: PulseBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 2) {
            // Center + button opens workout plans
            setState(() => _currentIndex = 2);
          } else {
            setState(() => _currentIndex = index);
          }
        },
      ),
    );
  }
}
