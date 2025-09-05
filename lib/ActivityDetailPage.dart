import 'package:flutter/material.dart';
import 'activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;
  
  const ActivityDetailPage({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    // แปลง DateTime เป็นข้อความด้วยวิธีพื้นฐาน
    String formattedDate = "${activity.dateTime.day}/${activity.dateTime.month}/${activity.dateTime.year}";
    String formattedTime = "${activity.dateTime.hour.toString().padLeft(2, '0')}:${activity.dateTime.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      appBar: AppBar(
        title: Text(activity.name),
        backgroundColor: const Color.fromARGB(255, 207, 84, 84),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              activity.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.category, color: Colors.grey[700]),
                const SizedBox(width: 6),
                Text(activity.category as String), 
                const SizedBox(width: 20),
                Icon(Icons.location_on, color: Colors.grey[700]),
                const SizedBox(width: 6),
                Text(activity.location),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.grey[700]),
                const SizedBox(width: 6),
                Text(formattedDate),
                const SizedBox(width: 20),
                Icon(Icons.access_time, color: Colors.grey[700]),
                const SizedBox(width: 6),
                Text(formattedTime),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'รายละเอียดกิจกรรม',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              activity.description,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
