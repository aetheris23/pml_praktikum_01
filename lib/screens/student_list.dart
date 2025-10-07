// lib/screens/student_list.dart
import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_detail.dart';

// Sample static data (sesuaikan / tambah)
List<Student> sampleStudents = [
  Student(
    id: 's1',
    npm: '18062001',
    name: 'Andi Saputra',
    major: 'Teknik Informatika',
    email: 'andi.saputra@example.com',
    photo: 'assets/photos/andi.jpg',
    achievements: [
      Achievement(title: 'IP Semester 1', year: '2023', score: 3.45),
      Achievement(title: 'Organisasi: Himpunan', year: '2023', score: 1.0),
      Achievement(title: 'Lomba Hackathon (Tim)', year: '2024', score: 2.0),
      Achievement(title: 'Publikasi Artikel', year: '2025', score: 1.0),
      Achievement(title: 'Kursus Flutter', year: '2024', score: 4.0),
    ],
  ),
  Student(
    id: 's2',
    npm: '18062002',
    name: 'Sinta Rahma',
    major: 'Sistem Informasi',
    email: 'sinta.rahma@example.com',
    photo: 'assets/photos/sinta.jpg',
    achievements: [
      Achievement(title: 'IP Semester 1', year: '2023', score: 3.80),
      Achievement(title: 'Volunteer IT', year: '2023', score: 1.0),
      Achievement(title: 'Lomba Desain UI', year: '2024', score: 2.0),
      Achievement(title: 'Magang Perusahaan', year: '2024', score: 3.5),
      Achievement(title: 'Sertifikat Data Science', year: '2025', score: 4.0),
    ],
  ),
  // Tambah lebih banyak student di sini...
];

class StudentListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Mahasiswa'),
      ),
      body: ListView.builder(
        itemCount: sampleStudents.length,
        itemBuilder: (ctx, i) {
          final s = sampleStudents[i];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(s.photo),
              ),
              title: Text(s.name),
              subtitle: Text('${s.npm} • ${s.major}'),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StudentDetailScreen(student: s),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
