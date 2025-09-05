import 'package:flutter/material.dart';
import 'activity_model.dart';  // สมมติว่า ActivityCategory อยู่ที่นี่
import 'AddActivityPage.dart' hide Activity;
import 'ActivityDetailPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RMUTR Activities',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Activity> activities = [];

  Widget buildActivityList(String category) {
    // กรองกิจกรรมตามประเภท
    final filteredActivities = category == 'ทั้งหมด'
        ? activities
        : activities.where((a) => a.category.toString().split('.').last == category).toList();  // แก้ไขตรงนี้

    if (filteredActivities.isEmpty) {
      return const Center(child: Text('ยังไม่มีข้อมูลกิจกรรม'));
    }

    return ListView.builder(
      itemCount: filteredActivities.length,
      itemBuilder: (context, index) {
        final activity = filteredActivities[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            title: Text(
              activity.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  activity.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.category, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(activity.category.toString().split('.').last),  // แก้ไขตรงนี้
                    const SizedBox(width: 16),
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(activity.location),
                  ],
                ),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActivityDetailPage(activity: activity),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("RMUTR Activities"),
          backgroundColor: const Color.fromARGB(255, 207, 84, 84),
          centerTitle: true,
          bottom: const TabBar(
            isScrollable: false,
            tabs: [
              Tab(icon: Icon(Icons.dashboard), text: 'ทั้งหมด'),
              Tab(icon: Icon(Icons.school), text: 'วิชาการ'),
              Tab(icon: Icon(Icons.sports_soccer), text: 'กีฬา'),
              Tab(icon: Icon(Icons.favorite), text: 'จิตอาสา'),
              Tab(icon: Icon(Icons.people), text: 'สังคม'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildActivityList('ทั้งหมด'),
            buildActivityList('วิชาการ'),
            buildActivityList('กีฬา'),
            buildActivityList('จิตอาสา'),
            buildActivityList('สังคม'),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 207, 84, 84),
          child: const Icon(Icons.add),
          onPressed: () async {
            final newActivity = await Navigator.push<Activity>(
              context,
              MaterialPageRoute(builder: (context) => const AddActivityPage()),
            );

            if (newActivity != null) {
              setState(() {
                activities.add(newActivity);
              });
            }
          },
        ),
      ),
    );
  }
}
