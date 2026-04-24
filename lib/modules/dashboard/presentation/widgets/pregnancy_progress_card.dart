import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

class PregnancyProgressCard extends StatelessWidget {
  const PregnancyProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SoftPanel(
      color: const Color(0xFFFFF0E9),
      padding: const EdgeInsets.fromLTRB(20, 20, 18, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your pregnancy',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.cardTitle.copyWith(
                    color: AppColors.textMedium,
                  ),
                ),
                const SizedBox(height: 16),
                const PregnancyWeekLine(),
                const SizedBox(height: 16),
                const RoseProgress(value: 0.6),
                const SizedBox(height: 12),
                Text(
                  '16 weeks to go',
                  style: textTheme.supportingText.copyWith(
                    color: AppColors.textMedium,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/baby_image.png',
                fit: BoxFit.cover,
                cacheWidth: 360,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PregnancyWeekLine extends StatelessWidget {
  const PregnancyWeekLine({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '24 weeks',
            style: textTheme.metric.copyWith(
              color: AppColors.textHigh,
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(bottom: 3),
            child: Text(
              '(2nd trimester)',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RoseProgress extends StatelessWidget {
  const RoseProgress({super.key, required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final progressWidth = math.max(18.0, width * value.clamp(0, 1));

        return SizedBox(
          height: 8,
          child: Stack(
            children: [
              Container(
                width: width,
                height: 8,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
              ),
              Container(
                width: progressWidth,
                height: 8,
                decoration: BoxDecoration(color: AppColors.rose, borderRadius: BorderRadius.circular(999)),
              ),
            ],
          ),
        );
      },
    );
  }
}
