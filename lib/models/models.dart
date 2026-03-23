class Exercise {
  final int number;
  final String name;
  final int sets;
  final String reps;
  final String weight;
  final int completedSets;

  Exercise({
    required this.number,
    required this.name,
    required this.sets,
    required this.reps,
    required this.weight,
    this.completedSets = 0,
  });
}

class Meal {
  final String name;
  final String mealType;
  final String time;
  final int kcal;
  final String emoji;

  Meal({
    required this.name,
    required this.mealType,
    required this.time,
    required this.kcal,
    required this.emoji,
  });
}

class Badge {
  final String emoji;
  final String name;
  final bool earned;

  Badge({
    required this.emoji,
    required this.name,
    required this.earned,
  });
}

class Challenge {
  final String emoji;
  final String name;
  final String progress;
  final double percentage;
  final bool isStrength;

  Challenge({
    required this.emoji,
    required this.name,
    required this.progress,
    required this.percentage,
    required this.isStrength,
  });
}
