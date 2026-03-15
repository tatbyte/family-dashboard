// family_data.dart
// Aggregate model that groups adults, events, and children from JSON assets.

import 'package:family_dashboard/models/adult.dart';
import 'package:family_dashboard/models/child.dart';
import 'package:family_dashboard/models/event.dart';

class FamilyData {
  const FamilyData({
    required this.adults,
    required this.events,
    required this.children,
  });

  final List<Adult> adults;
  final List<Event> events;
  final List<Child> children;

  factory FamilyData.fromJson(Map<String, dynamic> json) {
    return FamilyData(
      adults: (json['adults'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic item) => Adult.fromJson(item as Map<String, dynamic>))
          .toList(),
      events: (json['events'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic item) => Event.fromJson(item as Map<String, dynamic>))
          .toList(),
      children: (json['children'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic item) => Child.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}
