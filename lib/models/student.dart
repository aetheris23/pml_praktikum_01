// lib/models/student.dart
class Achievement {
  final String title;
  final String year;
  final double score; // numeric / bisa dinilai

  Achievement({required this.title, required this.year, required this.score});
}

class Student {
  final String id;
  final String npm;
  final String name;
  final String major;
  final String email;
  final String photo; // path to asset or network
  final List<Achievement> achievements;

  Student({
    required this.id,
    required this.npm,
    required this.name,
    required this.major,
    required this.email,
    required this.photo,
    required this.achievements,
  });
}
