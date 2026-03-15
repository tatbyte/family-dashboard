// adult.dart
// Adult model for family members shown in the adults section of the dashboard.

class Adult {
  const Adult({
    required this.name,
    required this.role,
    required this.dateOfBirth,
  });

  final String name;
  final String role;
  final DateTime dateOfBirth;

  factory Adult.fromJson(Map<String, dynamic> json) {
    return Adult(
      name: json['name'] as String,
      role: json['role'] as String,
      dateOfBirth: DateTime.parse(json['dob'] as String),
    );
  }
}
