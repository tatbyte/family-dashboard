// child.dart
// Child model for dashboard entries with safe parsing for optional DOB values.

class Child {
  const Child({
    required this.name,
    required this.rawDateOfBirth,
    required this.dateOfBirth,
  });

  final String name;
  final String? rawDateOfBirth;
  final DateTime? dateOfBirth;

  factory Child.fromJson(Map<String, dynamic> json) {
    final String? rawDateOfBirth = json['dob'] as String?;

    return Child(
      name: json['name'] as String,
      rawDateOfBirth: rawDateOfBirth,
      dateOfBirth: _tryParseDate(rawDateOfBirth),
    );
  }

  static DateTime? _tryParseDate(String? rawDate) {
    if (rawDate == null || rawDate.trim().isEmpty) {
      return null;
    }

    return DateTime.tryParse(rawDate);
  }
}
