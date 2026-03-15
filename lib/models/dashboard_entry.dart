// dashboard_entry.dart
// Unified view model used to render adult, child, and event rows consistently.

enum DashboardEntryKind { adult, child, event }

class DashboardEntry {
  const DashboardEntry({
    required this.kind,
    required this.name,
    required this.date,
    required this.statusLabel,
    required this.ageYears,
    required this.nextOccurrenceDays,
  });

  final DashboardEntryKind kind;
  final String name;
  final DateTime date;
  final String statusLabel;
  final int ageYears;
  final int nextOccurrenceDays;
}
