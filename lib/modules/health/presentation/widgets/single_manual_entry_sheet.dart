import 'package:flutter/material.dart';
import 'package:health/health.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../viewmodel/all_health_data_viewmodel.dart';

class SingleManualEntrySheet extends StatefulWidget {
  const SingleManualEntrySheet({
    super.key,
    required this.type,
    required this.unit,
    required this.label,
    required this.unitLabel,
    required this.icon,
    required this.accent,
  });

  final HealthDataType type;
  final HealthDataUnit unit;
  final String label;
  final String unitLabel;
  final IconData icon;
  final Color accent;

  @override
  State<SingleManualEntrySheet> createState() => _SingleManualEntrySheetState();
}

class _SingleManualEntrySheetState extends State<SingleManualEntrySheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    final parsed = num.tryParse(_controller.text.trim());
    if (parsed == null || parsed <= 0) return;

    Navigator.of(context).pop(
      ManualHealthEntryData(
        type: widget.type,
        unit: widget.unit,
        value: parsed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final textTheme = context.textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle indicator
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: AppColors.textLow.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Header row with icon
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: widget.accent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(widget.icon, color: widget.accent, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enter ${widget.label}',
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.textHigh,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Measured in ${widget.unitLabel}',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Input field
            TextFormField(
              controller: _controller,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.done,
              style: textTheme.headlineMedium?.copyWith(
                color: AppColors.textHigh,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '0',
                hintStyle: textTheme.headlineMedium?.copyWith(
                  color: AppColors.textLow.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w700,
                ),
                suffixText: widget.unitLabel,
                suffixStyle: textTheme.titleMedium?.copyWith(
                  color: AppColors.textMedium,
                ),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: widget.accent, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                errorStyle: textTheme.labelMedium?.copyWith(
                  color: AppColors.error,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a value';
                }
                final parsed = num.tryParse(value.trim());
                if (parsed == null) return 'Enter a valid number';
                if (parsed <= 0) return 'Value must be greater than zero';
                return null;
              },
              onFieldSubmitted: (_) => _submit(),
            ),

            const SizedBox(height: 24),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      side: BorderSide(
                        color: AppColors.textLow.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.textMedium,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: widget.accent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Save',
                      style: textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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
