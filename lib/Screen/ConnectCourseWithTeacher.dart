import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import '../DB/Database.dart';
import '../Screen/Model/ModelClass.dart'; // تأكد أن هذا الملف يحتوي على ClassWithDetails

class ClassManagementScreen extends ConsumerStatefulWidget {
  @override
  _ClassManagementScreenState createState() => _ClassManagementScreenState();
}

class _ClassManagementScreenState extends ConsumerState<ClassManagementScreen> {
  final _formKey = GlobalKey<FormState>();

  // متحكمات الإدخال
  String? selectedCourse;
  int? selectedTeacherId;
  final _sectionController = TextEditingController();
  final _roomController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة المحاضرات والشعب الدراسية"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[50],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- أولاً: نموذج الإضافة ---
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    crossAxisAlignment: WrapCrossAlignment.end,
                    children: [
                      // اختيار المادة
                      SizedBox(
                        width: 200,
                        child: FutureBuilder<List<Course>>(
                          future: db.select(db.courses).get(),
                          builder: (context, snapshot) {
                            return DropdownButtonFormField<String>(
                              value: selectedCourse,
                              decoration: const InputDecoration(labelText: "المادة", border: OutlineInputBorder()),
                              items: snapshot.data?.map((c) => DropdownMenuItem(
                                  value: c.course, child: Text(c.course))).toList(),
                              onChanged: (v) => setState(() => selectedCourse = v),
                              validator: (v) => v == null ? "مطلوب" : null,
                            );
                          },
                        ),
                      ),
                      // رقم الشعبة
                      SizedBox(
                        width: 120,
                        child: TextFormField(
                          controller: _sectionController,
                          decoration: const InputDecoration(labelText: "الشعبة", border: OutlineInputBorder()),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? "مطلوب" : null,
                        ),
                      ),
                      // اختيار المعلم
                      SizedBox(
                        width: 250,
                        child: FutureBuilder<List<Teacher>>(
                          future: db.select(db.teachers).get(),
                          builder: (context, snapshot) {
                            return DropdownButtonFormField<int>(
                              value: selectedTeacherId,
                              decoration: const InputDecoration(labelText: "المعلم", border: OutlineInputBorder()),
                              items: snapshot.data?.map((t) => DropdownMenuItem(
                                  value: t.teacherId, child: Text("${t.n1} ${t.n4}"))).toList(),
                              onChanged: (v) => setState(() => selectedTeacherId = v),
                              validator: (v) => v == null ? "مطلوب" : null,
                            );
                          },
                        ),
                      ),
                      // رقم القاعة
                      SizedBox(
                        width: 120,
                        child: TextFormField(
                          controller: _roomController,
                          decoration: const InputDecoration(labelText: "القاعة", border: OutlineInputBorder()),
                        ),
                      ),
                      // زر الحفظ
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text("إنشاء المحاضرة"),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(180, 55),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () => _saveClassAndUpdateTeacher(db),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
            const Text("المحاضرات المسجلة حالياً",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            // --- ثانياً: الجدول (تم تصحيح المسميات هنا) ---
            Expanded(
              child: FutureBuilder<List<ClassWithDetails>>(
                future: db.getAllClassesWithDetails(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final classes = snapshot.data ?? [];

                  return Card(
                    elevation: 2,
                    child: SingleChildScrollView(
                      child: DataTable(
                        headingRowColor: MaterialStateProperty.all(Colors.blueGrey[50]),
                        columns: const [
                          DataColumn(label: Text("المادة")),
                          DataColumn(label: Text("الشعبة")),
                          DataColumn(label: Text("ID")),
                          DataColumn(label: Text("اسم المعلم")),
                          DataColumn(label: Text("القاعة")), // هنا التعديل
                          DataColumn(label: Text("الإجراءات")),
                        ],
                        rows: classes.map((item) => DataRow(cells: [
                          DataCell(Text(item.courseName)),
                          DataCell(Text(item.section.toString())),
                          DataCell(Text(item.teacherId.toString())),
                          DataCell(Text(item.teacherName, style: const TextStyle(fontWeight: FontWeight.bold))),
                          // ✅ تم التصحيح: الموديل الخاص بك يستخدم roomName
                          DataCell(Text(item.roomName ?? "-")),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () async {
                                await (db.delete(db.classes)
                                  ..where((t) => t.course.equals(item.courseName) & t.section.equals(item.section))).go();
                                setState(() {});
                              },
                            ),
                          ),
                        ])).toList(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // منطق الحفظ مع مراعاة مسميات الـ Companion
  Future<void> _saveClassAndUpdateTeacher(AppDatabase db) async {
    if (!_formKey.currentState!.validate()) return;
    final section = int.parse(_sectionController.text);

    try {
      await db.transaction(() async {
        // 1. الإضافة في جدول classes
        // ملاحظة: في الـ Companion نستخدم roomClass لأنه اسم العمود في قاعدة البيانات
        await db.into(db.classes).insert(ClassesCompanion.insert(
          course: selectedCourse!,
          section: section,
          teacherId: selectedTeacherId!,
          startCourse: _selectedDate,
          roomClass: Value(_roomController.text),
          revenue: const Value(0.0),
          countStudent: const Value(0),
        ));

        // 2. تحديث المعلم (c1-c8) كما طلبتم
        final teacher = await (db.select(db.teachers)..where((t) => t.teacherId.equals(selectedTeacherId!))).getSingle();

        TeachersCompanion up;
        if (teacher.c1 == null) up = TeachersCompanion(c1: Value(selectedCourse), s1: Value(section));
        else if (teacher.c2 == null) up = TeachersCompanion(c2: Value(selectedCourse), s2: Value(section));
        else if (teacher.c3 == null) up = TeachersCompanion(c3: Value(selectedCourse), s3: Value(section));
        else if (teacher.c4 == null) up = TeachersCompanion(c4: Value(selectedCourse), s4: Value(section));
        else if (teacher.c5 == null) up = TeachersCompanion(c5: Value(selectedCourse), s5: Value(section));
        else if (teacher.c6 == null) up = TeachersCompanion(c6: Value(selectedCourse), s6: Value(section));
        else if (teacher.c7 == null) up = TeachersCompanion(c7: Value(selectedCourse), s7: Value(section));
        else if (teacher.c8 == null) up = TeachersCompanion(c8: Value(selectedCourse), s8: Value(section));
        else throw Exception("المعلم ممتلئ.");

        await (db.update(db.teachers)..where((t) => t.teacherId.equals(selectedTeacherId!))).write(up);
      });

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("تم الربط بنجاح")));
      _formKey.currentState!.reset();
      setState(() {
        selectedCourse = null;
        selectedTeacherId = null;
      });
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _showError(String msg) {
    showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text("خطأ"), content: Text(msg)));
  }
}