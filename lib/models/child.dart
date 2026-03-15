// child.dart
// Child model for dashboard entries, including an optional manual grade label.

class Child {
  const Child({required this.name, required this.dateOfBirth, this.grade});

  final String name;
  final DateTime dateOfBirth;
  final String? grade;

  factory Child.fromJson(Map<String, dynamic> json) {
    return Child(
      name: json['name'] as String,
      dateOfBirth: DateTime.parse(json['dob'] as String),
      grade: json['grade'] as String?,
    );
  }
}
