// family_data.dart
// Aggregate model that groups adults, events, children, and shared grade rules.

import 'package:family_dashboard/models/adult.dart';
import 'package:family_dashboard/models/child.dart';
import 'package:family_dashboard/models/event.dart';
import 'package:family_dashboard/models/grade_config.dart';

class FamilyData {
  const FamilyData({
    required this.adults,
    required this.events,
    required this.children,
    required this.grades,
  });

  final List<Adult> adults;
  final List<Event> events;
  final List<Child> children;
  final GradeConfig grades;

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
      grades: GradeConfig.fromJson(json['grades']),
    );
  }
}
