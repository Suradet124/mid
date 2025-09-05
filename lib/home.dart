import 'package:flutter/material.dart';
import 'AddActivityPage.dart';

// โมเดลเก็บข้อมูลกิจกรรม
class Activity {
  final String name;
  final String description;
  final String location;
  final String category;

  Activity({
    required this.name,
    required this.description,
    required this.location,
    required this.category,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Activity> activities = [];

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
            // แท็บ "ทั้งหมด" แสดงรายการกิจกรรมทั้งหมด
            activities.isEmpty
                ? const Center(child: Text('ยังไม่มีข้อมูลกิจกรรม'))
                : ListView.builder(
                    itemCount: activities.length,
                    itemBuilder: (context, index) {
                      final activity = activities[index];
                      return ListTile(
                        title: Text(activity.name),
                        subtitle: Text('${activity.category} • ${activity.location}'),
                      );
                    },
                  ),

            // แท็บอื่น ๆ แสดงข้อความชั่วคราว (สามารถพัฒนาเพิ่มต่อได้)
            const Center(child: Text('เนื้อหาแท็บ วิชาการ')),
            const Center(child: Text('เนื้อหาแท็บ กีฬา')),
            const Center(child: Text('เนื้อหาแท็บ จิตอาสา')),
            const Center(child: Text('เนื้อหาแท็บ สังคม')),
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
