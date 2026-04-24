import 'package:flutter/material.dart';
import 'package:health/health.dart';

import '../viewmodel/all_health_data_viewmodel.dart';

class BulkManualEntrySheet extends StatefulWidget {
  const BulkManualEntrySheet({super.key});

  @override
  State<BulkManualEntrySheet> createState() => _BulkManualEntrySheetState();
}

class _BulkManualEntrySheetState extends State<BulkManualEntrySheet> {
  final _formKey = GlobalKey<FormState>();

  final Map<HealthDataType, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (var option in _manualHealthEntryOptions) {
      _controllers[option.type] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    final List<ManualHealthEntryData> entries = [];

    for (var option in _manualHealthEntryOptions) {
      final text = _controllers[option.type]?.text.trim() ?? '';
      if (text.isNotEmpty) {
        final parsed = num.tryParse(text);
        if (parsed != null && parsed > 0) {
          entries.add(
            ManualHealthEntryData(
              type: option.type,
              unit: option.unit,
              value: parsed,
            ),
          );
        }
      }
    }

    if (entries.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least one value')),
      );
      return;
    }

    Navigator.of(context).pop(entries);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset + 16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Enter Health Data',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _manualHealthEntryOptions.map((option) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextFormField(
                        controller: _controllers[option.type],
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: option == _manualHealthEntryOptions.last
                            ? TextInputAction.done
                            : TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: option.label,
                          suffixText: option.unitLabel,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return null; // optional
                          }
                          final parsed = num.tryParse(value.trim());

                          if (parsed == null) {
                            return 'Enter a valid number';
                          }

                          if (parsed <= 0) {
                            return 'Value must be greater than zero';
                          }

                          return null;
                        },
                        onFieldSubmitted: option == _manualHealthEntryOptions.last
                            ? (_) => _submit()
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _submit,
                    child: const Text('Save All'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ManualHealthEntryOption {
  const _ManualHealthEntryOption({
    required this.label,
    required this.type,
    required this.unit,
    required this.unitLabel,
  });

  final String label;
  final HealthDataType type;
  final HealthDataUnit unit;
  final String unitLabel;
}

const _manualHealthEntryOptions = [
  _ManualHealthEntryOption(
    label: 'Steps',
    type: HealthDataType.STEPS,
    unit: HealthDataUnit.COUNT,
    unitLabel: 'count',
  ),
  _ManualHealthEntryOption(
    label: 'Heart rate',
    type: HealthDataType.HEART_RATE,
    unit: HealthDataUnit.BEATS_PER_MINUTE,
    unitLabel: 'bpm',
  ),
  _ManualHealthEntryOption(
    label: 'Weight',
    type: HealthDataType.WEIGHT,
    unit: HealthDataUnit.KILOGRAM,
    unitLabel: 'kg',
  ),
  _ManualHealthEntryOption(
    label: 'Body temperature',
    type: HealthDataType.BODY_TEMPERATURE,
    unit: HealthDataUnit.DEGREE_CELSIUS,
    unitLabel: 'deg C',
  ),
  _ManualHealthEntryOption(
    label: 'Oxygen saturation',
    type: HealthDataType.BLOOD_OXYGEN,
    unit: HealthDataUnit.PERCENT,
    unitLabel: '%',
  ),
  _ManualHealthEntryOption(
    label: 'Blood glucose',
    type: HealthDataType.BLOOD_GLUCOSE,
    unit: HealthDataUnit.MILLIGRAM_PER_DECILITER,
    unitLabel: 'mg/dL',
  ),
];
