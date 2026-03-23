import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildCaloriesCard(context),
              const SizedBox(height: 24),
              _buildQuickStats(),
              const SizedBox(height: 24),
              _buildRecentWorkouts(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good Morning 🌤', style: AppTextStyles.body),
            const SizedBox(height: 2),
            Text('Alex Johnson', style: AppTextStyles.heading1),
          ],
        ),
        GestureDetector(
          onTap: () {
            // Navigate to profile
          },
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                'A',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCaloriesCard(BuildContext context) {
    return GradientCard(
      gradient: AppColors.cardGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "TODAY'S CALORIES BURNED",
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '1,284',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Text(
                      'Goal: 1,500 kcal · 85% achieved',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text('🎯', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              StatChip(value: '8,432', label: 'STEPS'),
              const SizedBox(width: 10),
              StatChip(value: '4.2 km', label: 'DISTANCE'),
              const SizedBox(width: 10),
              StatChip(value: '54 min', label: 'ACTIVE'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Column(
      children: [
        SectionHeader(
          title: 'Quick Stats',
          actionText: 'See All',
          onAction: () {},
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _quickStatCard('❤️', '72', 'BPM'),
              const SizedBox(width: 12),
              _quickStatCard('💧', '1.8L', 'WATER'),
              const SizedBox(width: 12),
              _quickStatCard('😴', '7h 20m', 'SLEEP'),
              const SizedBox(width: 12),
              _quickStatCard('🔥', '12', 'STREAK'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quickStatCard(String emoji, String value, String label) {
    return PulseCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          Text(label, style: AppTextStyles.label),
        ],
      ),
    );
  }

  Widget _buildRecentWorkouts(BuildContext context) {
    return Column(
      children: [
        SectionHeader(
          title: 'Recent Workouts',
          actionText: 'See All',
          onAction: () {},
        ),
        const SizedBox(height: 12),
        _workoutCard(
          context,
          emoji: '🏃',
          name: 'Morning Run',
          details: '5.2 km · 32 min · 320 kcal',
          isDone: true,
          doneColor: AppColors.primary,
        ),
        const SizedBox(height: 10),
        _workoutCard(
          context,
          emoji: '🏋️',
          name: 'Upper Body Strength',
          details: '45 min · 6 exercises · 480 kcal',
          isDone: true,
          doneColor: AppColors.success,
        ),
      ],
    );
  }

  Widget _workoutCard(
    BuildContext context, {
    required String emoji,
    required String name,
    required String details,
    required bool isDone,
    required Color doneColor,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/workout-detail'),
      child: PulseCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.heading3.copyWith(fontSize: 15)),
                  const SizedBox(height: 3),
                  Text(details, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            if (isDone)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: doneColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Done ✓',
                  style: TextStyle(
                    color: doneColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
