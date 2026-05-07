import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nawatdesktop/Screen/Model/ModelClass.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';
import '../DB/Database.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  // ─── المتحكمات (Controllers) ─────────────────────────────────────────────
  // أبقيت عليها لأنها جزء لا يتجزأ من الحالة الرسومية للحقول
  final _sn1    = TextEditingController();
  final _sn2    = TextEditingController();
  final _sn3    = TextEditingController();
  final _sn4    = TextEditingController();
  final _sId    = TextEditingController();
  final _sPhone = TextEditingController();
  final _sEmail = TextEditingController();
  String? _gender ;

  // ─── قوائم البيانات (Data Placeholders) ──────────────────────────────────
  // هذه القوائم ستستخدمها لاحقاً عند كتابة منطق جلب البيانات
  final List<Course>  _courses  = [];
  final List<StudentData> _students = [];
  final bool _loading = false;
  final bool _hasMore = false;



  @override
  void dispose() {
    _sn1.dispose(); _sn2.dispose(); _sn3.dispose(); _sn4.dispose();
    _sId.dispose(); _sPhone.dispose(); _sEmail.dispose();
    super.dispose();
  }


  ClassWithDetails? _selectedClass;
  // ─── واجهة المستخدم (UI Build) ──────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sWidth  = ref.watch(screenWidthProvider);
    final sHeight = ref.watch(screenHeightProvider);

    final db = ref.watch(databaseProvider);

    final classesAsync = ref.watch(classesDetailsProvider);

    return classesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("خطأ: $err")),
        data: (allClasses) {
          return SizedBox.expand(
      child: Container(
        width: sWidth, height: sHeight,
        decoration: Appstyle().card(),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              // ── قسم نموذج الإدخال ────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: 700,
                  decoration: Appstyle().cardCounterScreen(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("نموذج إضافة طالب",
                          textDirection: TextDirection.rtl,
                          style: Appstyle().TitleText()),
                      Appstyle().DividerLine(),

                      _row([
                        _field("الاسم الأول *", _sn1),
                        _field("الاسم الثاني *", _sn2),
                        _field("الاسم الثالث",  _sn3),
                        _field("الاسم الرابع",  _sn4),
                      ]),
                      const SizedBox(height: 10),

                      _row([
                        _field("رقم الهوية", _sId),
                        _datePicker(),
                      ]),
                      const SizedBox(height: 10),

                      _row([
                        _genderDrop(),
                        _courseDrop(),
                        _paymentDrop(),
                      ]),
                      const SizedBox(height: 10),

                      _row([
                        _field("رقم الهاتف *",      _sPhone),
                        _field("البريد الإلكتروني", _sEmail),
                      ]),
                      const SizedBox(height: 16),

                      Appstyle().DividerLine(),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: ElevatedButton(
                          onPressed: () async{
                            if (_selectedClass == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("يرجى اختيار المادة الدراسية أولاً")),
                              );
                              return;
                            }

                          await db.into(db.student).insert(
                           StudentCompanion.insert(
                             id: Value(_sId.text),
                               n1: _sn1.text,
                               n2: _sn2.text,
                               n3: Value(_sn3.text),
                               n4: Value(_sn4.text),
                               gender: _gender!,
                               phoneNumber: _sPhone.text,
                               course: _selectedClass!.courseName ,
                               teacherId: _selectedClass!.teacherId),
                          );
                          },
                          style: ElevatedButton.styleFrom(
                            fixedSize: const Size(200, 55),
                            backgroundColor: Colors.teal,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                          child: const Text("إضافة طالب",
                              style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── قسم جدول البيانات ────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  decoration: Appstyle().cardCounterScreen(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildTableHeader(),
                      Appstyle().DividerLine(),

                      if (_students.isEmpty && !_loading)
                        const Center(child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Text("لا يوجد طلاب مسجلين حالياً"),
                        ))
                      else
                        _buildTable(),

                      if (_loading)
                        const Center(child: CircularProgressIndicator()),

                      if (_hasMore && !_loading)
                        Center(child: OutlinedButton(
                          onPressed: () {}, // منطق تحميل المزيد
                          child: const Text("تحميل المزيد"),
                        )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ); } );
  }

  // ─── أدوات مساعدة للواجهة (UI Helpers) ───────────────────────────────────

  Widget _buildTableHeader() {
    return Row(
      textDirection: TextDirection.rtl,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("قائمة الطلاب", style: Appstyle().TitleText()),
        IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
      ],
    );
  }

  Widget _buildTable() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DataTable(
        columns: const [
          DataColumn(label: Text("الاسم الكامل")),
          DataColumn(label: Text("رقم الهوية")),
          DataColumn(label: Text("الهاتف")),
          DataColumn(label: Text("المادة")),
          DataColumn(label: Text("الجنس")),
          DataColumn(label: Text("حالة السداد")),
        ],
        rows: const [], // سيتم تعبئتها عبر المابينج لاحقاً
      ),
    );
  }

  Widget _row(List<Widget> children) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      textDirection: TextDirection.rtl,
      children: children
          .expand((w) => [Expanded(child: w), const SizedBox(width: 10)])
          .toList()..removeLast(),
    ),
  );

  Widget _field(String label, TextEditingController ctrl) => TextField(
    controller: ctrl,
    textDirection: TextDirection.rtl,
    decoration: Appstyle().TextField_Style(label),
  );

  Widget _datePicker() => TextField(
    readOnly: true,
    decoration: Appstyle().TextFieldBirthDate_Style("تاريخ الميلاد"),
  );

  Widget _genderDrop() => DropdownButtonFormField<String>(
    items: ['ذكر', 'أنثى'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) {
      _gender = v;
    },
    decoration: Appstyle().TextField_Style("الجنس"),
  );

  Widget _courseDrop() {
    final classesAsync = ref.watch(classesDetailsProvider);

   return classesAsync.when(
       data: (list) => DropdownButtonFormField<ClassWithDetails>(

      hint: const Text("اختر المادة الدراسية"),
      items: list.map((item) {
        return DropdownMenuItem<ClassWithDetails>(
          value: item,
          child: Text(
            "${item.displayName} | السعر: ${item.price} | المدة: ${item.durationDays} يوم",
            textDirection: TextDirection.rtl,
            style: const TextStyle(fontSize: 12),
          ),
        );
      }).toList(),
         onChanged: (selected) {
        if (selected != null) {
          setState(() {
            _selectedClass = selected;
          });
             print("تم اختيار: ${selected.courseName}, المعلم ID: ${selected.teacherId}");
             // هنا يمكنك تحديث متغيرات الحالة لحفظ الاختيار
           }
         },

      decoration: Appstyle().TextField_Style("المادة"),
    ),
     loading: () => const LinearProgressIndicator(),
     error: (err, stack) => Text("خطأ في جلب البيانات"),
   );
  }


  Widget _paymentDrop() => DropdownButtonFormField<String>(
    items: ['مسدد', 'تقسيط', 'غير مسدد'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) {

    },
    decoration: Appstyle().TextField_Style("السداد"),
  );


}