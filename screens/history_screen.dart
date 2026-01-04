import 'package:flutter/material.dart';
import '../models/notice_model.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  // Temporary demo data (backend will replace this)
  List<Notice> get notices => [
    Notice(
      area: "East Legon",
      message: "Water interruption from 8am to 4pm",
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Notice(
      area: "Adenta",
      message: "Maintenance work ongoing",
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notices.length,
        itemBuilder: (context, index) {
          final notice = notices[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(Icons.water_drop, color: Color(0xFF0D47A1)),
              title: Text(
                notice.area,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(notice.message),
              trailing: Text(
                "${notice.date.day}/${notice.date.month}/${notice.date.year}",
                style: const TextStyle(fontSize: 12),
              ),
            ),
          );
        },
      ),
    );
  }
}
