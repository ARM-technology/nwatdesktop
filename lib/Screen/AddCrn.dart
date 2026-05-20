
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../DB/Database.dart';
import '../StateManagment/Riverpod.dart'; // تأكد من المسار الصحيح

class CourseManagementScreen extends ConsumerStatefulWidget {
  @override
  _CourseManagementScreenState createState() => _CourseManagementScreenState();
}

class _CourseManagementScreenState extends ConsumerState<CourseManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _daysController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- قسم إضافة كورس جديد ---
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Wrap( // Wrap مناسب لشاشات سطح المكتب لتوزيع العناصر
                    spacing: 20,
                    runSpacing: 10,
                    children: [
                      SizedBox(width: 200, child: TextFormField(controller: _nameController, decoration: InputDecoration(labelText: "اسم الكورس"), validator: (v) => v!.isEmpty ? "مطلوب" : null)),
                      SizedBox(width: 100, child: TextFormField(controller: _daysController, decoration: InputDecoration(labelText: "عدد الأيام"), keyboardType: TextInputType.number)),
                      SizedBox(width: 100, child: TextFormField(controller: _priceController, decoration: InputDecoration(labelText: "السعر"), keyboardType: TextInputType.number)),
                      SizedBox(width: 300, child: TextFormField(controller: _descController, decoration: InputDecoration(labelText: "الوصف"))),
                      ElevatedButton.icon(
                        icon: Icon(Icons.add),
                        label: Text("إضافة كورس"),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await db.into(db.courses).insert(CoursesCompanion.insert(
                              course: _nameController.text,
                              dayCourse: int.parse(_daysController.text),
                              price: double.parse(_priceController.text),
                              descreption: Value(_descController.text),
                            ));
                            _formKey.currentState!.reset();
                            setState(() {}); // لتحديث الجدول
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            // --- قسم جدول البيانات ---
            Expanded(
              child: FutureBuilder<List<Course>>(
                future: db.select(db.courses).get(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                  final list = snapshot.data!;
                  return Card(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        columns: [
                          DataColumn(label: Text("اسم الكورس")),
                          DataColumn(label: Text("الأيام")),
                          DataColumn(label: Text("السعر")),
                          DataColumn(label: Text("إجراءات")),
                        ],
                        rows: list.map((item) => DataRow(cells: [
                          DataCell(Text(item.course)),
                          DataCell(Text(item.dayCourse.toString())),
                          DataCell(Text(item.price.toString())),
                          DataCell(Row(
                            children: [
                              IconButton(icon: Icon(Icons.edit, color: Colors.blue), onPressed: () => _editCourse(item)),
                              IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: () async {
                                await (db.delete(db.courses)..where((t) => t.course.equals(item.course))).go();
                                setState(() {});
                              }),
                            ],
                          )),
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

  void _editCourse(Course course) {
    // منطق التعديل (فتح Dialog وتعبئة البيانات)
  }
}





/*


import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';
import '../DB/Database.dart';

/// شاشة تحتوي كارد إضافة كورس + كارد إضافة معلم جنباً إلى جنب
class AddCards extends ConsumerWidget {
  const AddCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          children: const [
            _AddCourseCard(),
            _AddTeacherCard(),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// كارد إضافة كورس
// ══════════════════════════════════════════════════════════════════════════════
class _AddCourseCard extends ConsumerStatefulWidget {
  const _AddCourseCard();

  @override
  ConsumerState<_AddCourseCard> createState() => _AddCourseCardState();
}

class _AddCourseCardState extends ConsumerState<_AddCourseCard> {
  final _course = TextEditingController();
  final _days   = TextEditingController();
  final _price  = TextEditingController();
  final _desc   = TextEditingController();

  @override
  void dispose() {
    _course.dispose();
    _days.dispose();
    _price.dispose();
    _desc.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_course.text.isEmpty || _days.text.isEmpty || _price.text.isEmpty) {
      _snack("اسم الكورس والأيام والسعر مطلوبة", error: true);
      return;
    }
    final days  = int.tryParse(_days.text);
    final price = double.tryParse(_price.text);
    if (days == null || price == null) {
      _snack("الأيام والسعر يجب أن تكون أرقاماً", error: true);
      return;
    }
    final db = ref.read(databaseProvider);
    try {
      await db.into(db.courses).insert(CoursesCompanion.insert(
        course:      _course.text.trim(),
        dayCourse:   days,
        price:       price,
        descreption: Value(_desc.text.isNotEmpty ? _desc.text.trim() : null),
      ));
      _snack("تم إضافة الكورس ✅");
      _course.clear();
      _days.clear();
      _price.clear();
      _desc.clear();
    } catch (e) {
      _snack("فشل الحفظ: $e", error: true);
    }
  }

  void _snack(String msg, {bool error = false}) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(msg, textDirection: TextDirection.rtl),
        backgroundColor: error ? Colors.red : Colors.teal,
      ));

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420,
      decoration: Appstyle().cardCounterScreen(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── عنوان الكارد ──────────────────────────────────────────────
          Row(
            children: [
              const Icon(Icons.menu_book_rounded, color: Colors.teal, size: 22),
              const SizedBox(width: 8),
              Text("إضافة كورس", style: Appstyle().TitleText()),
            ],
          ),
          Appstyle().DividerLine(),
          const SizedBox(height: 10),

          // ── اسم الكورس ────────────────────────────────────────────────
          _field("اسم الكورس / الكود *", _course),
          const SizedBox(height: 10),

          // ── الأيام + السعر ────────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: _field("عدد الأيام *", _days,
                    type: TextInputType.number),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _field("السعر *", _price,
                    type: TextInputType.number),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // ── الوصف ─────────────────────────────────────────────────────
          _field("الوصف (اختياري)", _desc, maxLines: 3),
          const SizedBox(height: 16),

          // ── زر الحفظ ─────────────────────────────────────────────────
          _saveButton("حفظ الكورس", _save),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// كارد إضافة معلم (البيانات الأساسية)
// ══════════════════════════════════════════════════════════════════════════════
class _AddTeacherCard extends ConsumerStatefulWidget {
  const _AddTeacherCard();

  @override
  ConsumerState<_AddTeacherCard> createState() => _AddTeacherCardState();
}

class _AddTeacherCardState extends ConsumerState<_AddTeacherCard> {
  final _n1    = TextEditingController();
  final _n2    = TextEditingController();
  final _n3    = TextEditingController();
  final _n4    = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _user  = TextEditingController();
  final _pass  = TextEditingController();

  @override
  void dispose() {
    _n1.dispose(); _n2.dispose(); _n3.dispose(); _n4.dispose();
    _phone.dispose(); _email.dispose(); _user.dispose(); _pass.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_n1.text.isEmpty || _n4.text.isEmpty || _phone.text.isEmpty) {
      _snack("الاسم الأول والرابع ورقم الهاتف مطلوبة", error: true);
      return;
    }
    final db = ref.read(databaseProvider);
    try {
      await db.into(db.teachers).insert(TeachersCompanion.insert(
        n1:          _n1.text.trim(),
        n2:          Value(_n2.text.isNotEmpty ? _n2.text.trim() : null),
        n3:          Value(_n3.text.isNotEmpty ? _n3.text.trim() : null),
        n4:          _n4.text.trim(),
        phoneNumber: _phone.text.trim(),
        email:       Value(_email.text.isNotEmpty ? _email.text.trim() : null),
        username:    Value(_user.text.isNotEmpty ? _user.text.trim() : null),
        pass:        Value(_pass.text.isNotEmpty ? _pass.text.trim() : null),
      ));
      _snack("تم إضافة المعلم ✅");
      _n1.clear(); _n2.clear(); _n3.clear(); _n4.clear();
      _phone.clear(); _email.clear(); _user.clear(); _pass.clear();
    } catch (e) {
      _snack("فشل الحفظ: $e", error: true);
    }
  }

  void _snack(String msg, {bool error = false}) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(msg, textDirection: TextDirection.rtl),
        backgroundColor: error ? Colors.red : Colors.teal,
      ));

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420,
      decoration: Appstyle().cardCounterScreen(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── عنوان الكارد ──────────────────────────────────────────────
          Row(
            children: [
              const Icon(Icons.person_add_alt_1_rounded,
                  color: Colors.teal, size: 22),
              const SizedBox(width: 8),
              Text("إضافة معلم", style: Appstyle().TitleText()),
            ],
          ),
          Appstyle().DividerLine(),
          const SizedBox(height: 10),

          // ── الاسم الرباعي ──────────────────────────────────────────────
          Row(children: [
            Expanded(child: _field("الاسم الأول *", _n1)),
            const SizedBox(width: 8),
            Expanded(child: _field("الاسم الثاني", _n2)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _field("الاسم الثالث", _n3)),
            const SizedBox(width: 8),
            Expanded(child: _field("الاسم الرابع *", _n4)),
          ]),
          const SizedBox(height: 10),

          // ── الهاتف + البريد ────────────────────────────────────────────
          Row(children: [
            Expanded(
              child: _field("رقم الهاتف *", _phone,
                  type: TextInputType.phone),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _field("البريد الإلكتروني", _email,
                  type: TextInputType.emailAddress),
            ),
          ]),
          const SizedBox(height: 10),

          // ── اسم المستخدم + كلمة المرور ────────────────────────────────
          Row(children: [
            Expanded(child: _field("اسم المستخدم", _user)),
            const SizedBox(width: 8),
            Expanded(child: _field("كلمة المرور", _pass, obscure: true)),
          ]),
          const SizedBox(height: 16),

          // ── زر الحفظ ─────────────────────────────────────────────────
          _saveButton("حفظ المعلم", _save),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// مساعدات مشتركة
// ══════════════════════════════════════════════════════════════════════════════

/// حقل نص موحّد
Widget _field(
    String label,
    TextEditingController ctrl, {
      TextInputType type = TextInputType.text,
      int maxLines = 1,
      bool obscure = false,
    }) =>
    TextField(
      controller: ctrl,
      textDirection: TextDirection.rtl,
      keyboardType: type,
      maxLines: maxLines,
      obscureText: obscure,
      decoration: Appstyle().TextField_Style(label),
    );

/// زر حفظ موحّد
Widget _saveButton(String label, VoidCallback onTap) => Align(
  alignment: Alignment.centerLeft,
  child: ElevatedButton.icon(
    onPressed: onTap,
    icon: const Icon(Icons.save_rounded, size: 18, color: Colors.white),
    label: Text(label, style: const TextStyle(color: Colors.white)),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
);


*/