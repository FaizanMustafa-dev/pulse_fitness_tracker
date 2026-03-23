import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../data/app_data.dart';
import '../models/models.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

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
              const Text('Nutrition', style: AppTextStyles.heading1),
              Text('Thursday, March 19', style: AppTextStyles.body),
              const SizedBox(height: 20),

              _buildMacroCard(),
              const SizedBox(height: 20),
              _buildMacroBars(),
              const SizedBox(height: 24),

              _buildSectionLabel('TODAY\'S MEALS'),
              const SizedBox(height: 12),
              ...AppData.todaysMeals.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _buildMealCard(m),
                  )),
              const SizedBox(height: 12),
              _buildAddMealButton(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(text, style: AppTextStyles.label.copyWith(fontSize: 11));
  }

  Widget _buildMacroCard() {
    return PulseCard(
      child: Row(
        children: [
          // Donut chart
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(100, 100),
                  painter: _DonutPainter(),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      '1,640',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text('kcal eaten', style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Macro breakdown
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _macroRow('Protein', AppColors.primary),
                const SizedBox(height: 8),
                _macroRow('Carbs', Colors.blue),
                const SizedBox(height: 8),
                _macroRow('Fat', AppColors.success),
                const SizedBox(height: 12),
                Text(
                  'Remaining',
                  style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                ),
                const Text(
                  '360 kcal',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _macroRow(String label, Color color) {
    final values = {'Protein': '142g', 'Carbs': '184g', 'Fat': '52g'};
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: AppTextStyles.body.copyWith(fontSize: 13)),
        const Spacer(),
        Text(
          values[label]!,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark),
        ),
      ],
    );
  }

  Widget _buildMacroBars() {
    return Column(
      children: [
        _macroProgressBar('Protein', AppColors.primary, 0.79, '142 / 180g'),
        const SizedBox(height: 12),
        _macroProgressBar('Carbs', Colors.blue, 0.84, '184 / 220g'),
        const SizedBox(height: 12),
        _macroProgressBar('Fat', AppColors.success, 0.74, '52 / 70g'),
      ],
    );
  }

  Widget _macroProgressBar(String label, Color color, double progress, String values) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.textDark)),
            Text(
              values,
              style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMealCard(Meal meal) {
    return PulseCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(meal.emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.name, style: AppTextStyles.heading3.copyWith(fontSize: 15)),
                const SizedBox(height: 3),
                Text('${meal.mealType} · ${meal.time}', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Text(
            '${meal.kcal} kcal',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddMealButton(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.25), width: 1.5, style: BorderStyle.solid),
        ),
        child: const Text(
          '+ Add Meal',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 10.0;

    final segments = [
      (0.38, AppColors.primary),   // Protein
      (0.42, Colors.blue),          // Carbs
      (0.20, AppColors.success),    // Fat
    ];

    double startAngle = -3.14159 / 2;
    for (final seg in segments) {
      final paint = Paint()
        ..color = seg.$2
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      final sweepAngle = 2 * 3.14159 * seg.$1 - 0.05;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += 2 * 3.14159 * seg.$1;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
