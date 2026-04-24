import 'package:flutter/material.dart';
import 'package:health/health.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

import '../utils/health_data_formatter.dart';

/// A health metric card that shows data when available,
/// or an "Add" state when no data exists. Tapping always triggers [onTap].
class HealthMetricCard extends StatelessWidget {
  const HealthMetricCard({super.key, required this.type, required this.style, required this.label, this.point, this.onTap});

  final HealthDataType type;
  final HealthMetricStyle style;
  final String label;
  final HealthDataPoint? point;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasData = point != null;

    return GestureDetector(
      onTap: onTap,
      child: SoftPanel(
        height: 118,
        color: style.background,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 13),
        child: hasData ? _DataContent(point: point!, style: style) : _EmptyContent(label: label, style: style),
      ),
    );
  }
}

// ─── Data content (existing data) ────────────────────────────────────────────

class _DataContent extends StatelessWidget {
  const _DataContent({required this.point, required this.style});

  final HealthDataPoint point;
  final HealthMetricStyle style;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final title = HealthDataFormatter.formatType(point.type);
    final value = HealthDataFormatter.formatValue(point);
    final unit = HealthDataFormatter.formatUnit(point.unit);
    final time = HealthDataFormatter.formatTimestamp(context, point);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _IconBadge(icon: style.icon, accent: style.accent),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(color: AppColors.textHigh),
              ),
            ),
            // Pencil tap hint
            // Icon(Icons.edit_rounded, size: 14, color: AppColors.textLow.withValues(alpha: 0.6)),
          ],
        ),
        const Spacer(),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, maxLines: 1, style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh)),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(unit, maxLines: 1, style: textTheme.labelMedium?.copyWith(color: AppColors.textMedium)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.access_time_rounded, size: 12, color: AppColors.textLow),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                time,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium!.copyWith(color: AppColors.textLow, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Empty content (no data yet) ─────────────────────────────────────────────

class _EmptyContent extends StatelessWidget {
  const _EmptyContent({required this.label, required this.style});

  final String label;
  final HealthMetricStyle style;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _IconBadge(icon: style.icon, accent: style.accent),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(color: AppColors.textHigh),
              ),
            ),
          ],
        ),
        const Spacer(),
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: style.accent.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.add_rounded, size: 18, color: style.accent),
            ),
            const SizedBox(width: 8),
            Text(
              'Tap to add',
              style: textTheme.labelMedium?.copyWith(color: style.accent, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text('No data recorded', style: textTheme.labelSmall?.copyWith(color: AppColors.textLow)),
      ],
    );
  }
}

// ─── Shared icon badge ────────────────────────────────────────────────────────

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, required this.accent});

  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 19),
    );
  }
}

// ─── Style model ──────────────────────────────────────────────────────────────

class HealthMetricStyle {
  const HealthMetricStyle({
    required this.icon,
    required this.accent,
    required this.background,
    required this.unit,
    required this.unitLabel,
  });

  final IconData icon;
  final Color accent;
  final Color background;
  final HealthDataUnit unit;
  final String unitLabel;
}
