import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nawatdesktop/Screen/AddStudent.dart';
import 'package:nawatdesktop/Screen/AddTeachers.dart';
import 'package:nawatdesktop/Screen/Home.dart';
import 'package:nawatdesktop/Screen/Management.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';

import 'Screen/AddCrn.dart';
import 'Screen/ConnectCourseWithTeacher.dart';
import 'Screen/Revenue.dart';

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp(home: MyApp()),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  @override
  ConsumerState<MyApp> createState() => _AppState();
}

class _AppState extends ConsumerState<MyApp> {

  // ✅ FIX 1: نقل تحديث الـ providers إلى initState بدلاً من build()
  // استدعاء addPostFrameCallback داخل build() يُضاف في كل إعادة بناء
  // وهذا يسبب حلقة لا نهائية من التحديثات → وهو سبب خطأ semantics.parentDataDirty
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final size = MediaQuery.of(context).size;
      ref.read(screenHeightProvider.notifier).state = size.height;
      ref.read(screenWidthProvider.notifier).state = size.width;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Row(
        children: [
          // ── القائمة الجانبية ──────────────────────────────────────────
          Container(
            width: screenWidth * 0.24,
            decoration: Appstyle().card(),
            child: ListView(
              children: [
                const SizedBox(height: 25),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 0,
                  child: const Text("إضافة مقرر"),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 1,
                  child: const Text("إضافة معلم"),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 2,
                  child: const Text("إضافة محاضرة"),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 3,
                  child: const Text("إضافة طالب"),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 4,
                  child: const Text("الشؤون المالية"),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // ✅ FIX 2: IndexedStack يحتوي على 4 عناصر فقط تتطابق مع أزرار القائمة (0-3)
          // الكود القديم كان فيه 5 عناصر مما يسبب عدم تطابق مع navIndexProvider
          Expanded(
            child: IndexedStack(
              index: ref.watch(navIndexProvider),
              children: [
                CourseManagementScreen(),      // index 0 — إضافة مقرر
                TeacherManagementScreen(),     // index 1 — إضافة معلم
                ClassManagementScreen(),       // index 2 — إضافة محاضرة
                StudentManagementScreen(),     // index 3 — إضافة طالب
                FinancialManagementScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}