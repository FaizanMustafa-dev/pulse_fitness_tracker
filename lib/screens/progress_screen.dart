import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../data/app_data.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _selectedPeriod = 0;
  final List<String> _periods = ['Week', 'Month', '3M', 'Year'];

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
              const Text('My Progress', style: AppTextStyles.heading1),
              const SizedBox(height: 4),
              Text('Track your fitness journey', style: AppTextStyles.body),
              const SizedBox(height: 20),

              FilterChipRow(
                options: _periods,
                initialIndex: _selectedPeriod,
                onChanged: (i) => setState(() => _selectedPeriod = i),
              ),
              const SizedBox(height: 20),

              _buildCaloriesChart(),
              const SizedBox(height: 16),
              _buildStatsGrid(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCaloriesChart() {
    return PulseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Calories Burned', style: AppTextStyles.heading3),
          const SizedBox(height: 4),
          const Text(
            '8,942',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            ),
          ),
          Text('This week · ↑ 12% vs last week', style: AppTextStyles.bodySmall),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: BarChart(
              values: AppData.weeklyCalories,
              labels: AppData.weekDays,
              activeColor: AppColors.primary,
              inactiveColor: Colors.grey.shade200,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.35,
      children: [
        _statCard('🏃', '24.8', 'KM RUN', '↑ 18%', isPositive: true),
        _statCard('⏱', '5h 42m', 'ACTIVE TIME', '↑ 8%', isPositive: true),
        _statCard('🏋️', '6', 'WORKOUTS', '↑ 2', isPositive: true),
        _statCard('⚖️', '74.2', 'WEIGHT KG', '↓ 0.8', isPositive: false),
      ],
    );
  }

  Widget _statCard(String emoji, String value, String label, String trend,
      {required bool isPositive}) {
    return PulseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          Text(label, style: AppTextStyles.label),
          const SizedBox(height: 4),
          Text(
            trend,
            style: TextStyle(
              color: isPositive ? AppColors.success : AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
