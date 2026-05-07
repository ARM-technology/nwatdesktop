class ClassWithDetails {
  final int teacherId;
  final String teacherName;
  final String courseName;
  final int section;
  final double price;
  final int durationDays;
  final DateTime startDate;

  ClassWithDetails({
    required this.teacherId,
    required this.teacherName,
    required this.courseName,
    required this.section,
    required this.price,
    required this.durationDays,
    required this.startDate,
  });

  // لعرض النص داخل الدروب داون
  String get displayName => "$courseName (شعبة $section) - أ. $teacherName";
}