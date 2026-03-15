// dashboard_entry_card.dart
// Reusable compact card for a single dashboard row with badge and metrics.

import 'package:family_dashboard/theme/app_theme.dart';
import 'package:family_dashboard/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class DashboardEntryCard extends StatelessWidget {
  const DashboardEntryCard({
    super.key,
    required this.name,
    required this.dateText,
    required this.statusLabel,
    required this.ageText,
    required this.nextText,
    required this.accentColor,
  });

  final String name;
  final String dateText;
  final String? statusLabel;
  final String ageText;
  final String nextText;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final bool hasStatusLabel =
        statusLabel != null && statusLabel!.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border),
      ),
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool stackedMetrics = constraints.maxWidth < 340;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          dateText,
                          style: AppTheme.monospace(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasStatusLabel) const SizedBox(width: 12),
                  if (hasStatusLabel)
                    Flexible(
                      child: StatusBadge(
                        label: statusLabel!,
                        color: accentColor,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (stackedMetrics) ...[
                _MetricTile(label: 'AGE', value: ageText),
                const SizedBox(height: 12),
                _MetricTile(label: 'NEXT', value: nextText),
              ] else
                Row(
                  children: [
                    Expanded(
                      child: _MetricTile(label: 'AGE', value: ageText),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricTile(label: 'NEXT', value: nextText),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceAlt,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTheme.monospace(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
