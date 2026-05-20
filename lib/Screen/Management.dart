import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';
import '../DB/Database.dart';
import 'AddCrn.dart';
import 'ConnectCourseWithTeacher.dart';
/*
// ─── Providers محلية ─────────────────────────────────────────────────────────
final _tabProvider = StateProvider<int>((ref) => 0);

// ─────────────────────────────────────────────────────────────────────────────
class Management extends ConsumerStatefulWidget {
  @override
  ConsumerState<Management> createState() => _ManagementState();
}

class _ManagementState extends ConsumerState<Management> {
  @override
  Widget build(BuildContext context) {
    final tab = ref.watch(_tabProvider);
    return Container(
      decoration: Appstyle().card(),
      child: Column(
        children: [
          // ── شريط التبويبات ───────────────────────────────────────────────
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              children: [
                _tab("إضافة معلم", 0, tab),
                _tab("إضافة مادة", 1, tab),
                _tab("إضافة مقرر دراسي", 4, tab),
                _tab("جدول المعلمين", 2, tab),
                _tab("المواد والشعب", 3, tab),
              ],
            ),
          ),
          const Divider(height: 1),
          // ── المحتوى ──────────────────────────────────────────────────────
          Expanded(
            child: IndexedStack(
              index: tab,
              children: const [
                _AddTeacher(),        // 0
                AddCards(),         // 1
                _TeachersTable(),     // 2
                _CoursesClassesTable(), // 3
                AddCRN(),            // 4 ✅
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(String label, int index, int current) => Expanded(
    child: InkWell(
      onTap: () => ref.read(_tabProvider.notifier).state = index,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: current == index ? Colors.teal : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontWeight: current == index ? FontWeight.bold : FontWeight.normal,
            color: current == index ? Colors.teal : Colors.grey[700],
          ),
        ),
      ),
    ),
  );
}

// ─── إضافة معلم ──────────────────────────────────────────────────────────────
class _AddTeacher extends ConsumerStatefulWidget {
  const _AddTeacher();
  @override
  ConsumerState<_AddTeacher> createState() => _AddTeacherState();
}

class _AddTeacherState extends ConsumerState<_AddTeacher> {
  final _n1 = TextEditingController();
  final _n2 = TextEditingController();
  final _n3 = TextEditingController();
  final _n4 = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _user = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _n1.dispose();
    _n2.dispose();
    _n3.dispose();
    _n4.dispose();
    _phone.dispose();
    _email.dispose();
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_n1.text.isEmpty || _n4.text.isEmpty || _phone.text.isEmpty) {
      _snack("الاسم الأول والرابع والهاتف مطلوبة", error: true);
      return;
    }
    final db = ref.read(databaseProvider);
    try {
      await db.into(db.teachers).insert(TeachersCompanion.insert(
        n1: _n1.text,
        n2: Value(_n2.text.isNotEmpty ? _n2.text : null),
        n3: Value(_n3.text.isNotEmpty ? _n3.text : null),
        n4: _n4.text,
        phoneNumber: _phone.text,
        email: Value(_email.text.isNotEmpty ? _email.text : null),
        username: Value(_user.text.isNotEmpty ? _user.text : null),
        pass: Value(_pass.text.isNotEmpty ? _pass.text : null),
      ));
      _snack("تم إضافة المعلم ✅");
      _n1.clear(); _n2.clear(); _n3.clear(); _n4.clear();
      _phone.clear(); _email.clear(); _user.clear(); _pass.clear();
    } catch (e) {
      _snack("فشل: $e", error: true);
    }
  }

  void _snack(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, textDirection: TextDirection.rtl),
      backgroundColor: error ? Colors.red : Colors.teal,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Align(
        alignment: Alignment.topRight,
        child: Container(
          width: 700,
          decoration: Appstyle().cardCounterScreen(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("إضافة معلم جديد",
                  textDirection: TextDirection.rtl,
                  style: Appstyle().TitleText()),
              Appstyle().DividerLine(),
              _row([
                _f("الاسم الأول *", _n1),
                _f("الاسم الثاني", _n2),
                _f("الاسم الثالث", _n3),
                _f("الاسم الرابع *", _n4),
              ]),
              const SizedBox(height: 10),
              _row([
                _f("رقم الهاتف *", _phone),
                _f("البريد الإلكتروني", _email),
              ]),
              const SizedBox(height: 10),
              _row([_f("اسم المستخدم", _user), _f("كلمة المرور", _pass)]),
              const SizedBox(height: 16),
              Appstyle().DividerLine(),
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    fixedSize: const Size(180, 50),
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text("حفظ المعلم",
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(List<Widget> ch) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      textDirection: TextDirection.rtl,
      children: ch
          .expand((w) => [Expanded(child: w), const SizedBox(width: 10)])
          .toList()
        ..removeLast(),
    ),
  );

  Widget _f(String label, TextEditingController ctrl) => TextField(
    controller: ctrl,
    textDirection: TextDirection.rtl,
    decoration: Appstyle().TextField_Style(label),
  );
}




// ─── جدول المعلمين (عرض + تعديل) ────────────────────────────────────────────
class _TeachersTable extends ConsumerStatefulWidget {
  const _TeachersTable();
  @override
  ConsumerState<_TeachersTable> createState() => _TeachersTableState();
}

class _TeachersTableState extends ConsumerState<_TeachersTable> {
  List<Teacher> _teachers = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final db = ref.read(databaseProvider);
    final list = await db.select(db.teachers).get();
    setState(() => _teachers = list);
  }

  Future<void> _delete(int id) async {
    final db = ref.read(databaseProvider);
    await (db.delete(db.teachers)..where((t) => t.teacherId.equals(id))).go();
    _load();
  }

  void _showEditDialog(Teacher t) {
    final n1    = TextEditingController(text: t.n1);
    final n2    = TextEditingController(text: t.n2 ?? '');
    final n3    = TextEditingController(text: t.n3 ?? '');
    final n4    = TextEditingController(text: t.n4);
    final phone = TextEditingController(text: t.phoneNumber);
    final email = TextEditingController(text: t.email ?? '');
    final user  = TextEditingController(text: t.username ?? '');
    final pass  = TextEditingController(text: t.pass ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("تعديل: ${t.n1} ${t.n4}",
            textDirection: TextDirection.rtl),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(textDirection: TextDirection.rtl, children: [
                Expanded(child: _df("الاسم الأول *", n1)),
                const SizedBox(width: 8),
                Expanded(child: _df("الاسم الثاني", n2)),
                const SizedBox(width: 8),
                Expanded(child: _df("الاسم الثالث", n3)),
                const SizedBox(width: 8),
                Expanded(child: _df("الاسم الرابع *", n4)),
              ]),
              const SizedBox(height: 8),
              Row(textDirection: TextDirection.rtl, children: [
                Expanded(child: _df("الهاتف *", phone)),
                const SizedBox(width: 8),
                Expanded(child: _df("البريد", email)),
              ]),
              const SizedBox(height: 8),
              Row(textDirection: TextDirection.rtl, children: [
                Expanded(child: _df("اسم المستخدم", user)),
                const SizedBox(width: 8),
                Expanded(child: _df("كلمة المرور", pass)),
              ]),
            ]),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () async {
              final db = ref.read(databaseProvider);
              await (db.update(db.teachers)
                ..where((x) => x.teacherId.equals(t.teacherId)))
                  .write(TeachersCompanion(
                n1:          Value(n1.text),
                n2:          Value(n2.text.isNotEmpty ? n2.text : null),
                n3:          Value(n3.text.isNotEmpty ? n3.text : null),
                n4:          Value(n4.text),
                phoneNumber: Value(phone.text),
                email:       Value(email.text.isNotEmpty ? email.text : null),
                username:    Value(user.text.isNotEmpty ? user.text : null),
                pass:        Value(pass.text.isNotEmpty ? pass.text : null),
              ));
              Navigator.pop(context);
              _load();
            },
            child: const Text("حفظ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _df(String label, TextEditingController ctrl) => TextField(
    controller: ctrl,
    textDirection: TextDirection.rtl,
    decoration: Appstyle().TextField_Style(label),
  );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("قائمة المعلمين (${_teachers.length})",
                  textDirection: TextDirection.rtl,
                  style: Appstyle().TitleText()),
              IconButton(
                  onPressed: _load,
                  icon: const Icon(Icons.refresh),
                  tooltip: "تحديث"),
            ],
          ),
          Appstyle().DividerLine(),
          if (_teachers.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text("لا يوجد معلمون",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            Directionality(
              textDirection: TextDirection.rtl,
              child: DataTable(
                headingRowColor:
                WidgetStateProperty.all(Colors.teal.withOpacity(0.1)),
                columns: const [
                  DataColumn(label: Text("#")),
                  DataColumn(label: Text("الاسم الكامل")),
                  DataColumn(label: Text("الهاتف")),
                  DataColumn(label: Text("البريد")),
                  DataColumn(label: Text("إجراءات")),
                ],
                rows: _teachers.map((t) {
                  final name = [t.n1, t.n2, t.n3, t.n4]
                      .where((n) => n != null && n.isNotEmpty)
                      .join(' ');
                  return DataRow(cells: [
                    DataCell(Text(t.teacherId.toString())),
                    DataCell(Text(name)),
                    DataCell(Text(t.phoneNumber)),
                    DataCell(Text(t.email ?? '-')),
                    DataCell(Row(children: [
                      IconButton(
                          icon: const Icon(Icons.edit,
                              color: Colors.teal, size: 18),
                          onPressed: () => _showEditDialog(t)),
                      IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.red, size: 18),
                          onPressed: () => _delete(t.teacherId)),
                    ])),
                  ]);
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── جدول المواد والشعب (عرض + تعديل) ───────────────────────────────────────
class _CoursesClassesTable extends ConsumerStatefulWidget {
  const _CoursesClassesTable();
  @override
  ConsumerState<_CoursesClassesTable> createState() =>
      _CoursesClassesTableState();
}

class _CoursesClassesTableState extends ConsumerState<_CoursesClassesTable> {
  List<Course>      _courses = [];
  List<ClassesData> _classes = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final db = ref.read(databaseProvider);
    final c  = await db.select(db.courses).get();
    final cl = await db.select(db.classes).get();
    setState(() { _courses = c; _classes = cl; });
  }

  Future<void> _deleteCourse(String id) async {
    final db = ref.read(databaseProvider);
    await (db.delete(db.courses)..where((c) => c.course.equals(id))).go();
    _load();
  }

  void _showEditCourse(Course c) {
    final days  = TextEditingController(text: c.dayCourse.toString());
    final price = TextEditingController(text: c.price.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("تعديل: ${c.course}", textDirection: TextDirection.rtl),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            controller: days,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.rtl,
            decoration: Appstyle().TextField_Style("عدد الأيام"),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: price,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.rtl,
            decoration: Appstyle().TextField_Style("السعر"),
          ),
        ]),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () async {
              final db = ref.read(databaseProvider);
              await (db.update(db.courses)
                ..where((x) => x.course.equals(c.course)))
                  .write(CoursesCompanion(
                dayCourse: Value(int.tryParse(days.text) ?? c.dayCourse),
                price:     Value(double.tryParse(price.text) ?? c.price),
              ));
              Navigator.pop(context);
              _load();
            },
            child: const Text("حفظ"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // ── المواد ──────────────────────────────────────────────────────
          Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("المواد الدراسية (${_courses.length})",
                  textDirection: TextDirection.rtl,
                  style: Appstyle().TitleText()),
              IconButton(
                  onPressed: _load,
                  icon: const Icon(Icons.refresh),
                  tooltip: "تحديث"),
            ],
          ),
          Appstyle().DividerLine(),
          if (_courses.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("لا توجد مواد",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(color: Colors.grey)),
            )
          else
            Directionality(
              textDirection: TextDirection.rtl,
              child: DataTable(
                headingRowColor:
                WidgetStateProperty.all(Colors.teal.withOpacity(0.1)),
                columns: const [
                  DataColumn(label: Text("اسم الكورس")),
                  DataColumn(label: Text("الأيام")),
                  DataColumn(label: Text("السعر")),
                  DataColumn(label: Text("إجراءات")),
                ],
                rows: _courses
                    .map((c) => DataRow(cells: [
                  DataCell(Text(c.course)),
                  DataCell(Text(c.dayCourse.toString())),
                  DataCell(Text(c.price.toStringAsFixed(2))),
                  DataCell(Row(children: [
                    IconButton(
                        icon: const Icon(Icons.edit,
                            color: Colors.teal, size: 18),
                        onPressed: () => _showEditCourse(c)),
                    IconButton(
                        icon: const Icon(Icons.delete,
                            color: Colors.red, size: 18),
                        onPressed: () => _deleteCourse(c.course)),
                  ])),
                ]))
                    .toList(),
              ),
            ),

          const SizedBox(height: 24),

          // ── الشعب ──────────────────────────────────────────────────────
          Text("الشعب (${_classes.length})",
              textDirection: TextDirection.rtl,
              style: Appstyle().TitleText()),
          Appstyle().DividerLine(),
          if (_classes.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("لا توجد شعب",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(color: Colors.grey)),
            )
          else
            Directionality(
              textDirection: TextDirection.rtl,
              child: DataTable(
                headingRowColor:
                WidgetStateProperty.all(Colors.teal.withOpacity(0.1)),
                columns: const [
                  DataColumn(label: Text("المادة")),
                  DataColumn(label: Text("الشعبة")),
                  DataColumn(label: Text("المعلم")),
                  DataColumn(label: Text("القاعة")),
                  DataColumn(label: Text("تاريخ البدء")),
                  DataColumn(label: Text("الطلاب")),
                ],
                rows: _classes
                    .map((cl) => DataRow(cells: [
                  DataCell(Text(cl.course)),
                  DataCell(Text(cl.section.toString())),
                  DataCell(Text(cl.teacherId.toString())),
                  DataCell(Text(cl.roomClass ?? '-')),
                  DataCell(Text(
                      cl.startCourse.toString().split(' ')[0])),
                  DataCell(
                      Text(cl.countStudent?.toString() ?? '0')),
                ]))
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}

*/