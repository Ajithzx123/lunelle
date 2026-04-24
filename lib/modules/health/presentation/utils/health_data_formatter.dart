import 'package:flutter/material.dart';
import 'package:health/health.dart';

class HealthDataFormatter {
  const HealthDataFormatter._();

  static String formatType(HealthDataType type) {
    return type.name.replaceAll('_', ' ');
  }

  static String formatUnit(HealthDataUnit unit) {
    switch (unit) {
      case HealthDataUnit.BEATS_PER_MINUTE:
        return 'bpm';
      case HealthDataUnit.COUNT:
        return 'count';
      case HealthDataUnit.DEGREE_CELSIUS:
        return 'deg C';
      case HealthDataUnit.KILOCALORIE:
      case HealthDataUnit.LARGE_CALORIE:
        return 'kcal';
      case HealthDataUnit.MILLIMETER_OF_MERCURY:
        return 'mmHg';
      case HealthDataUnit.NO_UNIT:
      case HealthDataUnit.UNKNOWN_UNIT:
        return '';
      case HealthDataUnit.PERCENT:
        return '%';
      default:
        return unit.name.replaceAll('_', ' ').toLowerCase();
    }
  }

  static String formatValue(HealthDataPoint point) {
    final value = point.value;

    if (value is NumericHealthValue) {
      return _formatNumber(value.numericValue);
    }

    if (value is WorkoutHealthValue) {
      return _formatWorkoutValue(value);
    }

    if (value is WorkoutRouteHealthValue) {
      return '${value.locations.length} route samples';
    }

    if (value is ActivityIntensityHealthValue) {
      return '${_formatNumber(value.minutes)} min ${value.intensityLevel.name.replaceAll('_', ' ')}';
    }

    if (value is SkinTemperatureHealthValue) {
      if (value.temperature != null) {
        return _formatNumber(value.temperature!);
      }

      return 'delta ${_formatSignedNumber(value.temperatureDelta)}';
    }

    return value.toString();
  }

  static String formatTimestamp(BuildContext context, HealthDataPoint point) {
    final latest = point.dateTo.isAfter(point.dateFrom)
        ? point.dateTo
        : point.dateFrom;
    final localizations = MaterialLocalizations.of(context);
    final date = localizations.formatMediumDate(latest);
    final time = localizations.formatTimeOfDay(TimeOfDay.fromDateTime(latest));

    return '$date at $time';
  }

  static String _formatWorkoutValue(WorkoutHealthValue value) {
    final parts = <String>[value.workoutActivityType.name.replaceAll('_', ' ')];

    if (value.totalDistance != null && value.totalDistanceUnit != null) {
      parts.add(
        '${_formatNumber(value.totalDistance!)} ${formatUnit(value.totalDistanceUnit!)}',
      );
    }

    if (value.totalEnergyBurned != null &&
        value.totalEnergyBurnedUnit != null) {
      parts.add(
        '${_formatNumber(value.totalEnergyBurned!)} ${formatUnit(value.totalEnergyBurnedUnit!)}',
      );
    }

    if (value.totalSteps != null && value.totalStepsUnit != null) {
      parts.add(
        '${_formatNumber(value.totalSteps!)} ${formatUnit(value.totalStepsUnit!)}',
      );
    }

    return parts.join(', ');
  }

  static String _formatSignedNumber(num value) {
    final formatted = _formatNumber(value.abs());
    return value >= 0 ? '+$formatted' : '-$formatted';
  }

  static String _formatNumber(num value) {
    if (value is int || value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
