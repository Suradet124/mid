enum ActivityCategory {
  academic, sports, volunteer, society
}

class Activity {
  final String name;
  final String description;
  final String location;
  final ActivityCategory category;
  final DateTime dateTime;
  final String imageAsset;

  Activity({
    required this.name,
    required this.description,
    required this.location,
    required this.category,
    required this.dateTime,
    required this.imageAsset,
  });

  // แปลง ActivityCategory เป็น String
  String get categoryName => category.toString().split('.').last;
  
  // แปลง String เป็น ActivityCategory
  static ActivityCategory fromString(String category) {
    return ActivityCategory.values.firstWhere((e) => e.toString().split('.').last == category);
  }
}
