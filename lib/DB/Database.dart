import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../Screen/Model/ModelClass.dart';

part 'Database.g.dart';

@DriftDatabase(include: {'Tables.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  Stream<List<TypedResult>> watchClassesBrief() {
    return (selectOnly(classes)
      ..addColumns([classes.course, classes.roomClass]))
        .watch();
  }
  @override
  int get schemaVersion => 1;

  // ✅ FIX: Ensures all tables are created on first launch
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
  );

  // أضف هذه الدالة داخل كلاس قاعدة البيانات AppDatabase
  Future<List<ClassWithDetails>> getAllClassesWithDetails() async {
    final query = select(classes).join([
      innerJoin(courses, courses.course.equalsExp(classes.course)),
      innerJoin(teachers, teachers.teacherId.equalsExp(classes.teacherId)),
    ]);

    return query.map((row) {
      return ClassWithDetails(
        teacherId: row.readTable(teachers).teacherId,
        teacherName: "${row.readTable(teachers).n1} ${row.readTable(teachers).n4}",
        courseName: row.readTable(classes).course,
        section: row.readTable(classes).section,
        price: row.readTable(courses).price,
        durationDays: row.readTable(courses).dayCourse,
        startDate: row.readTable(classes).startCourse,
        roomName: row.readTable(classes).roomClass,
      );
    }).get();
  }
}