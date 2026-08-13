class SyllabusItem {
  final String topic;
  final String description;

  const SyllabusItem({
    required this.topic,
    required this.description,
  });
}

class Semester {
  final String title;
  final String duration;
  final List<SyllabusItem> subjects;

  const Semester({
    required this.title,
    required this.duration,
    required this.subjects,
  });
}

enum CourseCategory {
  it,
  graphicDesign,
  webDevelopment,
  videoEditing,
  diploma,
}

class Course {
  final String id;
  final String title;
  final String category;
  final CourseCategory categoryEnum;
  final String description;
  final List<SyllabusItem> syllabus;
  final List<Semester>? semesters;
  final String duration;
  final int monthlyFee;
  final bool isPremium;
  final String icon;

  const Course({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryEnum,
    required this.description,
    required this.syllabus,
    this.semesters,
    required this.duration,
    required this.monthlyFee,
    this.isPremium = false,
    required this.icon,
  });
}
