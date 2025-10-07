// lib/screens/student_detail.dart
import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  const StudentDetailScreen({Key? key, required this.student}) : super(key: key);

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 5, child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ach = student.achievements;
    return Scaffold(
      appBar: AppBar(title: Text(student.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 56,
              backgroundImage: AssetImage(student.photo),
            ),
            SizedBox(height: 12),
            Text(student.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _buildInfoTile('NPM', student.npm),
            _buildInfoTile('Program Studi', student.major),
            _buildInfoTile('Email', student.email),
            SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Pencapaian & Aktivitas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 8),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: ach.length,
              separatorBuilder: (_, __) => Divider(),
              itemBuilder: (ctx, i) {
                final a = ach[i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(a.title),
                  subtitle: Text('Tahun: ${a.year}'),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(a.score.toString(), style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('skor')
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // contoh aksi tambahan: tampilkan statistik sederhana
                final avg = ach.map((e) => e.score).reduce((a,b)=>a+b)/ach.length;
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text('Statistik ${student.name}'),
                    content: Text('Rata-rata skor pencapaian: ${avg.toStringAsFixed(2)}'),
                    actions: [
                      TextButton(onPressed: ()=>Navigator.of(context).pop(), child: Text('Tutup'))
                    ],
                  ),
                );
              },
              icon: Icon(Icons.bar_chart),
              label: Text('Lihat Statistik'),
            ),
          ],
        ),
      ),
    );
  }
}
