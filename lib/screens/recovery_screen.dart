import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../data/app_data.dart';

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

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
              const Text('Recovery', style: AppTextStyles.heading1),
              Row(
                children: [
                  Text('Rest day — recover well ', style: AppTextStyles.body),
                  const Text('🌙', style: TextStyle(fontSize: 14)),
                ],
              ),
              const SizedBox(height: 20),

              _buildRecoveryScoreCard(),
              const SizedBox(height: 16),
              _buildMetricsGrid(),
              const SizedBox(height: 16),
              _buildSleepChart(),
              const SizedBox(height: 20),
              _buildGuidedButton(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecoveryScoreCard() {
    return PulseCard(
      child: Row(
        children: [
          CircularProgressWidget(
            progress: 0.76,
            size: 90,
            strokeWidth: 10,
            color: AppColors.purple,
            backgroundColor: AppColors.purpleLight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '76',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.purple,
                  ),
                ),
                Text(
                  '/ 100',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Good Recovery',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.purple,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your body is 76% recovered from yesterday\'s intense session',
                  style: AppTextStyles.body.copyWith(fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.purpleLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Ready tomorrow ✓',
                    style: TextStyle(
                      color: AppColors.purple,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _metricCard('❤️', '58 bpm', 'RESTING HR', AppColors.primary),
        _metricCard('😴', '7h 48m', 'SLEEP', const Color(0xFFF59E0B)),
        _metricCard('💧', '2.1L', 'HYDRATION', const Color(0xFF0891B2)),
        _metricCard('🧠', 'High', 'HRV SCORE', AppColors.success),
      ],
    );
  }

  Widget _metricCard(String emoji, String value, String label, Color valueColor) {
    return PulseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: valueColor,
            ),
          ),
          Text(label, style: AppTextStyles.label.copyWith(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildSleepChart() {
    return PulseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Sleep Quality', style: AppTextStyles.heading3),
              const Text(
                '7h 48m',
                style: TextStyle(
                  color: AppColors.purple,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: _SleepBarChart(data: AppData.sleepData),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: AppData.sleepTimes
                .map((t) => Text(t, style: AppTextStyles.bodySmall.copyWith(fontSize: 11)))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidedButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.purpleLight,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🧘', style: TextStyle(fontSize: 18)),
            SizedBox(width: 8),
            Text(
              'Start Guided Recovery',
              style: TextStyle(
                color: AppColors.purple,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SleepBarChart extends StatelessWidget {
  final List<double> data;

  const _SleepBarChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: data.map((val) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Container(
              height: 80 * val,
              decoration: BoxDecoration(
                color: AppColors.purple.withOpacity(0.3 + val * 0.3),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
