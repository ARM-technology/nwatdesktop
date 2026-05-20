import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart'; // ✅ FIX: StateProvider lives here in Riverpod v3
import 'package:nawatdesktop/DB/Database.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../Screen/Model/ModelClass.dart';

final navIndexProvider = StateProvider<int>((ref) => 0);

final screenWidthProvider = StateProvider<double>((ref) => 0.0);

final screenHeightProvider = StateProvider<double>((ref) => 0.0);

final birthDateProvider = StateProvider<String>((ref) => "");

final selectedGenderProvider = StateProvider<String>((ref) => "ذكر");

final selectCourseProvider = StateProvider<String?>((ref) => null);

final selectPymantProvider = StateProvider<String?>((ref) => null);

final selectTeacherProvider = StateProvider<String?>((ref) => null);


// بروفريدر لماب الكورسات
final coursesMapProvider = StateProvider<Map<String, Course>>((ref) => {});

// بروفريدر لماب المعلمين
final teachersMapProvider = StateProvider<Map<int, Teacher>>((ref) => {});

// بروفريدر لماب الشعب (تأكد من استخدام النوع ClassesData أو الاسم المولد عندك)
final classesMapProvider = StateProvider<Map<int, ClassesData>>((ref) => {});


final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(_openConnection());
  ref.onDispose(() => db.close());
  return db;
});

// ✅ FIX: Use path_provider so the DB file is placed in the correct app
//         documents directory — avoids "no such table" from a stale db.sqlite
//         sitting in an arbitrary working directory.
QueryExecutor _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'nawat_db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}





final classesDetailsProvider = FutureProvider<List<ClassWithDetails>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.getAllClassesWithDetails();
});