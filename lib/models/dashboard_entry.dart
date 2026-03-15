// dashboard_entry.dart
// Unified view model used to render adult, child, and event rows consistently.

enum DashboardEntryKind { adult, child, event }

class DashboardEntry {
  const DashboardEntry({
    required this.kind,
    required this.name,
    required this.dateText,
    required this.statusLabel,
    required this.ageText,
    required this.nextText,
    this.schoolAge,
  });

  final DashboardEntryKind kind;
  final String name;
  final String dateText;
  final String? statusLabel;
  final String ageText;
  final String nextText;
  final int? schoolAge;
}
