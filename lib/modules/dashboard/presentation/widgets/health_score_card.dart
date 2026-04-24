import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SoftPanel(
      color: AppColors.secondarySoft,
      padding: const EdgeInsets.fromLTRB(20, 20, 18, 18),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 370;
          final ringSize = compact ? 124.0 : 144.0;

          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text('Your Health Score', style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh)),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.info_outline_rounded, color: AppColors.textLow, size: 20),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      "You're on the right track!\nKeep nurturing your\nbody and mind.",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(color: AppColors.textHigh),
                    ),
                    const SizedBox(height: 18),
                    InsightButton(compact: compact),
                  ],
                ),
              ),
              SizedBox(width: compact ? 10 : 16),
              SizedBox(width: ringSize, height: ringSize, child: const HealthScoreRing()),
            ],
          );
        },
      ),
    );
  }
}

class InsightButton extends StatelessWidget {
  const InsightButton({super.key, required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return TextButton.icon(
      onPressed: () {},
      iconAlignment: IconAlignment.end,
      icon: const Icon(Icons.arrow_forward_rounded, size: 19),
      label: Text(
        'See insights',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
      style: TextButton.styleFrom(
        fixedSize: Size(compact ? 136 : 156, 42),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        backgroundColor: const Color(0xFFEEDBFA),
        foregroundColor: AppColors.secondary,
        shape: const StadiumBorder(),
      ),
    );
  }
}

class HealthScoreRing extends StatelessWidget {
  const HealthScoreRing({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        const Positioned.fill(child: CustomPaint(painter: HealthRingPainter(value: 0.84))),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('84', style: textTheme.metric.copyWith(color: AppColors.textHigh)),
            const SizedBox(height: 10),
            const Icon(Icons.favorite_rounded, color: AppColors.secondary, size: 20),
          ],
        ),
        const Positioned(right: 3, top: 23, child: Icon(Icons.auto_awesome_rounded, color: Color(0xFFCDB4FF), size: 28)),
      ],
    );
  }
}

class HealthRingPainter extends CustomPainter {
  const HealthRingPainter({required this.value});

  final double value;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) / 2 - 14;
    final rect = Rect.fromCircle(center: center, radius: radius);
    const start = -math.pi / 2;

    final track = Paint()
      ..color = const Color(0xFFE6D7FF)
      ..strokeWidth = 13
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final progress = Paint()
      ..color = AppColors.secondary
      ..strokeWidth = 13
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final gap = Paint()
      ..color = AppColors.secondarySoft
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, track);
    canvas.drawArc(rect, start, math.pi * 2 * value, false, progress);

    for (final angle in [0.22, 1.48, 2.95, 4.08]) {
      canvas.drawArc(rect, angle, 0.18, false, gap);
    }

    final dot = Paint()..color = AppColors.secondary;
    final dotAngle = start + math.pi * 2 * value;
    canvas.drawCircle(Offset(center.dx + math.cos(dotAngle) * radius, center.dy + math.sin(dotAngle) * radius), 4, dot);
  }

  @override
  bool shouldRepaint(covariant HealthRingPainter oldDelegate) {
    return oldDelegate.value != value;
  }
}
