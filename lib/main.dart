import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_scaffold.dart';
import 'screens/active_workout_screen.dart';
import 'screens/workout_detail_screen.dart';
import 'screens/nutrition_screen.dart';
import 'screens/achievements_screen.dart';
import 'screens/recovery_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const PulseApp());
}

class PulseApp extends StatelessWidget {
  const PulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pulse — Fitness Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (ctx) => const OnboardingScreen(),
        '/home': (ctx) => const MainScaffold(initialTab: 0),
        '/progress': (ctx) => const MainScaffold(initialTab: 1),
        '/workout-plans': (ctx) => const MainScaffold(initialTab: 2),
        '/explore': (ctx) => const MainScaffold(initialTab: 3),
        '/profile': (ctx) => const MainScaffold(initialTab: 4),
        '/active-workout': (ctx) => const ActiveWorkoutScreen(),
        '/workout-detail': (ctx) => const WorkoutDetailScreen(),
        '/nutrition': (ctx) => const NutritionScreen(),
        '/achievements': (ctx) => const AchievementsScreen(),
        '/recovery': (ctx) => const RecoveryScreen(),
      },
    );
  }
}
