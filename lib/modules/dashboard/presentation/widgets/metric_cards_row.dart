import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

class MetricCardsRow extends StatelessWidget {
  const MetricCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 431) {
          return const Column(
            children: [
              Row(
                children: [
                  Expanded(child: SleepMetricCard()),
                  SizedBox(width: 12),
                  Expanded(child: ActivityMetricCard()),
                ],
              ),
              SizedBox(height: 12),
              WideHeartRateMetricCard(),
            ],
          );
        }

        return const Row(
          children: [
            Expanded(child: SleepMetricCard()),
            SizedBox(width: 12),
            Expanded(child: ActivityMetricCard()),
            SizedBox(width: 12),
            Expanded(child: HeartRateMetricCard()),
          ],
        );
      },
    );
  }
}

class SleepMetricCard extends StatelessWidget {
  const SleepMetricCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const MetricCard(
      title: 'Sleep',
      value: '7h 15m',
      status: 'Good',
      statusColor: AppColors.secondary,
      icon: Icons.nights_stay_rounded,
      accent: AppColors.secondary,
      background: Color(0xFFF7EFF8),
    );
  }
}

class ActivityMetricCard extends StatelessWidget {
  const ActivityMetricCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const MetricCard(
      title: 'Activity',
      value: '6,842',
      status: 'Steps today',
      statusColor: Color(0xFF2AB57B),
      icon: Icons.directions_walk_rounded,
      accent: AppColors.success,
      background: Color(0xFFF1F8F2),
    );
  }
}

class HeartRateMetricCard extends StatelessWidget {
  const HeartRateMetricCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const MetricCard(
      title: 'Heart Rate',
      value: '72 bpm',
      status: 'Normal',
      statusColor: AppColors.primary,
      icon: Icons.favorite_rounded,
      accent: AppColors.primary,
      background: Color(0xFFFFF1F1),
    );
  }
}

class WideHeartRateMetricCard extends StatelessWidget {
  const WideHeartRateMetricCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WideMetricCard(
      title: 'Heart Rate',
      value: '72 bpm',
      status: 'Normal',
      statusColor: AppColors.primary,
      icon: Icons.favorite_rounded,
      accent: AppColors.primary,
      background: Color(0xFFFFF1F1),
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.status,
    required this.statusColor,
    required this.icon,
    required this.accent,
    required this.background,
  });

  final String title;
  final String value;
  final String status;
  final Color statusColor;
  final IconData icon;
  final Color accent;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SoftPanel(
      height: 118,
      color: background,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                child: Icon(icon, color: Colors.white, size: 19),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(color: AppColors.textHigh),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.textHigh, size: 20),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, maxLines: 1, style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium!.copyWith(
                    color: statusColor == AppColors.primary ? AppColors.textLow : statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WideMetricCard extends StatelessWidget {
  const WideMetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.status,
    required this.statusColor,
    required this.icon,
    required this.accent,
    required this.background,
  });

  final String title;
  final String value;
  final String status;
  final Color statusColor;
  final IconData icon;
  final Color accent;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SoftPanel(
      height: 78,
      color: background,
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.cardTitle.copyWith(color: AppColors.textHigh),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        status,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelMedium!.copyWith(color: AppColors.textLow, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, maxLines: 1, style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh)),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textHigh, size: 22),
        ],
      ),
    );
  }
}
