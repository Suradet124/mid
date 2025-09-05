import 'package:flutter/material.dart';
import 'activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _formKey = GlobalKey<FormState>();
  String activityName = '';
  String description = '';
  String location = '';
  ActivityCategory selectedCategory = ActivityCategory.academic;
  DateTime selectedDateTime = DateTime.now();
  String selectedImage = 'assets/1.png';

  final List<String> imageOptions = [
    'assets/1.png',
    'assets/2.png',
    'assets/3.png',
    'assets/4.png',
    'assets/5.png',
  ];

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(selectedDateTime),
      );

      if (time != null) {
        setState(() {
          selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มกิจกรรม'),
        backgroundColor: const Color.fromARGB(255, 207, 84, 84),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ชื่อกิจกรรม'),
                TextFormField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'กรอกชื่อกิจกรรม',
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'กรุณากรอกชื่อกิจกรรม' : null,
                  onSaved: (value) => activityName = value ?? '',
                ),
                const SizedBox(height: 16),

                const Text('รายละเอียด'),
                TextFormField(
                  maxLines: 3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'กรอกรายละเอียดกิจกรรม',
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'กรุณากรอกรายละเอียด' : null,
                  onSaved: (value) => description = value ?? '',
                ),
                const SizedBox(height: 16),

                const Text('สถานที่'),
                TextFormField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'กรอกสถานที่จัดกิจกรรม',
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'กรุณากรอกสถานที่' : null,
                  onSaved: (value) => location = value ?? '',
                ),
                const SizedBox(height: 16),

                const Text('ประเภทกิจกรรม'),
                DropdownButtonFormField<ActivityCategory>(
                  value: selectedCategory,
                  items: ActivityCategory.values.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category.toString().split('.').last),
                    );
                  }).toList(),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),

                const Text('เลือกรูปภาพกิจกรรม'),
                DropdownButtonFormField<String>(
                  value: selectedImage,
                  items: imageOptions.map((img) {
                    String imageName = img.split('/').last; // ชื่อไฟล์ (เช่น 1.png, 2.png)
                    String displayName = 'ภาพกิจกรรม ${imageName.split('.').first}'; // แสดงเป็น "ภาพกิจกรรม 1", "ภาพกิจกรรม 2"
                    return DropdownMenuItem(
                      value: img,
                      child: Text(displayName), // ใช้ displayName แทนการแสดงชื่อไฟล์
                    );
                  }).toList(),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      selectedImage = value!;
                    });
                  },
                ),
                const SizedBox(height: 10),
                Center(
                  child: Image.asset(
                    selectedImage,
                    height: 150, // แสดงรูปภาพที่เลือก
                    width: 150, // กำหนดขนาดของรูปภาพให้เหมาะสม
                    fit: BoxFit.cover, // กำหนดการครอบภาพให้พอดีกับกรอบ
                  ),
                ),
                const SizedBox(height: 16),

                const Text('วันที่และเวลา'),
                TextButton(
                  onPressed: _selectDateTime,
                  child: Text(
                    '${selectedDateTime.day}/${selectedDateTime.month}/${selectedDateTime.year} ${selectedDateTime.hour}:${selectedDateTime.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 182, 39, 29),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        Navigator.pop(
                          context,
                          Activity(
                            name: activityName,
                            description: description,
                            location: location,
                            category: selectedCategory,
                            dateTime: selectedDateTime,
                            imageAsset: selectedImage,
                          ),
                        );
                      }
                    },
                    child: const Text('บันทึกกิจกรรม', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
