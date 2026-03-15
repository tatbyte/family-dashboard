// event.dart
// Event model for anniversaries and other recurring family milestones.

class Event {
  const Event({
    required this.name,
    required this.type,
    required this.date,
    required this.status,
  });

  final String name;
  final String type;
  final DateTime date;
  final String status;

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      name: json['name'] as String,
      type: json['type'] as String,
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
    );
  }
}
