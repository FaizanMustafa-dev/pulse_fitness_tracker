import '../models/models.dart';

class AppData {
  static final List<Exercise> upperBodyExercises = [
    Exercise(number: 1, name: 'Bench Press', sets: 4, reps: '10-12', weight: '80kg', completedSets: 2),
    Exercise(number: 2, name: 'Incline DB Press', sets: 3, reps: '12', weight: '30kg'),
    Exercise(number: 3, name: 'Pull-Ups', sets: 4, reps: '8-10', weight: 'BW'),
    Exercise(number: 4, name: 'Overhead Press', sets: 3, reps: '10', weight: '60kg'),
    Exercise(number: 5, name: 'Cable Rows', sets: 3, reps: '12', weight: '50kg'),
  ];

  static final List<Meal> todaysMeals = [
    Meal(name: 'Oats & Berries', mealType: 'Breakfast', time: '8:00 AM', kcal: 420, emoji: '🥣'),
    Meal(name: 'Grilled Chicken Salad', mealType: 'Lunch', time: '1:00 PM', kcal: 680, emoji: '🥗'),
    Meal(name: 'Protein Shake', mealType: 'Snack', time: '4:30 PM', kcal: 540, emoji: '🍌'),
  ];

  static final List<Badge> badges = [
    Badge(emoji: '🏆', name: 'First Workout', earned: true),
    Badge(emoji: '💪', name: '10 Workouts', earned: true),
    Badge(emoji: '🔥', name: '7-Day Streak', earned: true),
    Badge(emoji: '🏃', name: '50km Run', earned: true),
    Badge(emoji: '👑', name: '30-Day Streak', earned: false),
    Badge(emoji: '🥇', name: '100 Workouts', earned: false),
  ];

  static final List<Challenge> challenges = [
    Challenge(
      emoji: '🏋️',
      name: 'Strength Month',
      progress: '18 / 25 workouts completed',
      percentage: 0.72,
      isStrength: true,
    ),
    Challenge(
      emoji: '🏃',
      name: 'Run 100km',
      progress: '68.4 / 100 km',
      percentage: 0.68,
      isStrength: false,
    ),
  ];

  // Weekly calorie data for progress chart
  static final List<double> weeklyCalories = [
    1200, 1500, 1100, 1800, 900, 1600, 400,
  ];

  static const List<String> weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  // Sleep quality data for recovery chart
  static final List<double> sleepData = [0.3, 0.5, 0.7, 0.9, 0.6, 0.8, 0.5];
  static const List<String> sleepTimes = ['10pm', '', '2am', '', '6am'];
}
