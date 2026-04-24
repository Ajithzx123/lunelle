import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health/health.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../providers/health_providers.dart';
import '../viewmodel/all_health_data_viewmodel.dart';
import '../widgets/health_metric_card.dart';
import '../widgets/single_manual_entry_sheet.dart';

// ─── Priority metrics displayed in the grid ───────────────────────────────────

const _priorityMetrics = <_MetricConfig>[
  _MetricConfig(
    type: HealthDataType.HEART_RATE,
    label: 'Heart Rate',
    style: HealthMetricStyle(
      icon: Icons.favorite_rounded,
      accent: AppColors.primary,
      background: AppColors.primarySoft,
      unit: HealthDataUnit.BEATS_PER_MINUTE,
      unitLabel: 'bpm',
    ),
  ),
  _MetricConfig(
    type: HealthDataType.STEPS,
    label: 'Steps',
    style: HealthMetricStyle(
      icon: Icons.directions_walk_rounded,
      accent: AppColors.success,
      background: AppColors.successSoft,
      unit: HealthDataUnit.COUNT,
      unitLabel: 'count',
    ),
  ),
  _MetricConfig(
    type: HealthDataType.WEIGHT,
    label: 'Weight',
    style: HealthMetricStyle(
      icon: Icons.monitor_weight_rounded,
      accent: AppColors.secondary,
      background: AppColors.secondarySoft,
      unit: HealthDataUnit.KILOGRAM,
      unitLabel: 'kg',
    ),
  ),
  _MetricConfig(
    type: HealthDataType.BODY_TEMPERATURE,
    label: 'Temperature',
    style: HealthMetricStyle(
      icon: Icons.thermostat_rounded,
      accent: AppColors.warning,
      background: AppColors.warningSoft,
      unit: HealthDataUnit.DEGREE_CELSIUS,
      unitLabel: '°C',
    ),
  ),
  _MetricConfig(
    type: HealthDataType.BLOOD_OXYGEN,
    label: 'Oxygen Saturation',
    style: HealthMetricStyle(
      icon: Icons.air_rounded,
      accent: AppColors.info,
      background: AppColors.infoSoft,
      unit: HealthDataUnit.PERCENT,
      unitLabel: '%',
    ),
  ),
  _MetricConfig(
    type: HealthDataType.BLOOD_GLUCOSE,
    label: 'Blood Glucose',
    style: HealthMetricStyle(
      icon: Icons.water_drop_rounded,
      accent: Color(0xFFF08A5D),
      background: AppColors.peach,
      unit: HealthDataUnit.MILLIGRAM_PER_DECILITER,
      unitLabel: 'mg/dL',
    ),
  ),
];

// ─── View ─────────────────────────────────────────────────────────────────────

class AllHealthDataView extends ConsumerStatefulWidget {
  const AllHealthDataView({super.key});

  @override
  ConsumerState<AllHealthDataView> createState() => _AllHealthDataViewState();
}

class _AllHealthDataViewState extends ConsumerState<AllHealthDataView> {
  // ── Data fetch (low priority, lives in AppBar) ──────────────────────────────
  Future<void> _fetchHealthData() async {
    await ref.read(allHealthDataProvider.notifier).fetchAllHealthData();
  }

  Future<void> _confirmHealthConnectInstall() async {
    final shouldOpenStore = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Install Health Connect?'),
        content: const Text(
          'Health Connect is required to sync health data. Open the Play Store to install or update it?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Open Play Store'),
          ),
        ],
      ),
    );

    if (shouldOpenStore != true || !mounted) return;
    await ref.read(allHealthDataProvider.notifier).installHealthConnect();
  }

  // ── Per-card manual entry ───────────────────────────────────────────────────
  Future<void> _showEntrySheet(_MetricConfig config) async {
    final entry = await showModalBottomSheet<ManualHealthEntryData>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => SingleManualEntrySheet(
        type: config.type,
        unit: config.style.unit,
        label: config.label,
        unitLabel: config.style.unitLabel,
        icon: config.style.icon,
        accent: config.style.accent,
      ),
    );

    if (entry == null || !mounted) return;

    ref.read(allHealthDataProvider.notifier).addMultipleManualHealthData([entry]);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${config.label} updated!'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── Build ───────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(allHealthDataProvider);

    // Build a lookup map from the current health data list
    final dataByType = <HealthDataType, HealthDataPoint>{};
    for (final point in state.healthDataList) {
      dataByType.putIfAbsent(point.type, () => point);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text('Health Data'),
        actions: [
          // Error badge if Health Connect unavailable
          if (state.error != null && state.canInstallHealthConnect)
            IconButton(
              tooltip: 'Install Health Connect',
              onPressed: _confirmHealthConnectInstall,
              icon: const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
            ),
          // Fetch / refresh — low priority, icon only
          IconButton(
            tooltip: 'Sync from Health Connect',
            onPressed: state.isLoading ? null : _fetchHealthData,
            icon: state.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SubtitleBar(
                    hasError: state.error != null && !state.canInstallHealthConnect,
                    errorMessage: state.error,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: state.isLoading ? null : _fetchHealthData,
                    icon: state.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.watch_rounded, size: 20),
                    label: Text(
                      state.isLoading ? 'Syncing data...' : 'Sync Wearable Data',
                      style: context.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Priority metrics grid ─────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final config = _priorityMetrics[index];
                  return HealthMetricCard(
                    type: config.type,
                    style: config.style,
                    label: config.label,
                    point: dataByType[config.type],
                    onTap: () => _showEntrySheet(config),
                  );
                },
                childCount: _priorityMetrics.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 118,
              ),
            ),
          ),

          // ── Extra data from Health Connect (types outside priority list) ───
          if (_extraPoints(state.healthDataList, dataByType).isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Text(
                  'Additional Records',
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppColors.textHigh,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final point = _extraPoints(state.healthDataList, dataByType)[index];
                  return HealthMetricCard(
                    type: point.type,
                    style: _styleForType(point.type),
                    label: point.type.name.replaceAll('_', ' '),
                    point: point,
                    onTap: null, // read-only for extra types
                  );
                },
                childCount: _extraPoints(state.healthDataList, dataByType).length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 118,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<HealthDataPoint> _extraPoints(
    List<HealthDataPoint> all,
    Map<HealthDataType, HealthDataPoint> priorityMap,
  ) {
    final priorityTypes = _priorityMetrics.map((m) => m.type).toSet();
    final seen = <HealthDataType>{};
    return all.where((p) {
      if (priorityTypes.contains(p.type)) return false;
      return seen.add(p.type);
    }).toList();
  }

  HealthMetricStyle _styleForType(HealthDataType type) {
    const fallback = HealthMetricStyle(
      icon: Icons.health_and_safety_rounded,
      accent: AppColors.secondary,
      background: AppColors.secondarySoft,
      unit: HealthDataUnit.NO_UNIT,
      unitLabel: '',
    );
    try {
      return _priorityMetrics.firstWhere((m) => m.type == type).style;
    } catch (_) {
      return fallback;
    }
  }
}

// ─── Subtitle bar ─────────────────────────────────────────────────────────────

class _SubtitleBar extends StatelessWidget {
  const _SubtitleBar({required this.hasError, this.errorMessage});

  final bool hasError;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    if (hasError) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.warningSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded, size: 16, color: AppColors.warning),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                errorMessage ?? 'Could not sync data',
                style: context.textTheme.labelMedium?.copyWith(color: AppColors.textMedium),
              ),
            ),
          ],
        ),
      );
    }

    return Text(
      'Tap any card to add or update a reading. Use ↻ to sync from Health Connect.',
      style: context.textTheme.bodySmall?.copyWith(color: AppColors.textLow),
    );
  }
}

// ─── Config model ─────────────────────────────────────────────────────────────

class _MetricConfig {
  const _MetricConfig({
    required this.type,
    required this.label,
    required this.style,
  });

  final HealthDataType type;
  final String label;
  final HealthMetricStyle style;
}
