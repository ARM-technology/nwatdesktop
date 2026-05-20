import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import '../DB/Database.dart';
import '../Screen/Model/ModelClass.dart';

class StudentManagementScreen extends ConsumerStatefulWidget {
  const StudentManagementScreen({Key? key}) : super(key: key);

  @override
  _StudentManagementScreenState createState() => _StudentManagementScreenState();
}

class _StudentManagementScreenState extends ConsumerState<StudentManagementScreen> {
  final _formKey = GlobalKey<FormState>();

  // متحكمات النصوص
  final _idController = TextEditingController();
  final _n1 = TextEditingController();
  final _n2 = TextEditingController();
  final _n3 = TextEditingController();
  final _n4 = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _cashCtrl = TextEditingController(text: '0');
  final _cardCtrl = TextEditingController(text: '0');
  final _transferCtrl = TextEditingController(text: '0');

  List<ClassWithDetails> _classesList = [];
  int? _selectedClassIndex;
  String _paymentStatus = 'مدفوع بالكامل';
  bool _isLoadingClasses = true;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      final db = ref.read(databaseProvider);
      final data = await db.getAllClassesWithDetails();
      if (mounted) {
        setState(() {
          _classesList = data;
          _isLoadingClasses = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingClasses = false);
    }
  }

  @override
  void dispose() {
    _idController.dispose();
    _n1.dispose(); _n2.dispose(); _n3.dispose(); _n4.dispose();
    _phone.dispose(); _email.dispose();
    _cashCtrl.dispose(); _cardCtrl.dispose(); _transferCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.read(databaseProvider);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text("إدارة شؤون الطلاب"), centerTitle: true),
        body: Column(
          children: [
            _buildEntryForm(db),
            const Divider(height: 2, thickness: 2),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  const Icon(Icons.people, color: Colors.blue),
                  const SizedBox(width: 10),
                  Text("قائمة الطلاب المسجلين", style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
            ),
            Expanded(child: _buildStudentTable(db)),
          ],
        ),
      ),
    );
  }

  Widget _buildEntryForm(AppDatabase db) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10, runSpacing: 10,
                    children: [
                      _buildTextField(_idController, "رقم الهوية", width: 180),
                      _buildTextField(_n1, "الاسم الأول", width: 130),
                      _buildTextField(_n2, "اسم الأب", width: 130),
                      _buildTextField(_n3, "الجد", width: 130),
                      _buildTextField(_n4, "العائلة", width: 130),
                      _buildTextField(_phone, "الجوال", width: 150),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      SizedBox(width: 300, child: _classDropdown()),
                      const SizedBox(width: 15),
                      _buildPriceBadge(),
                      const SizedBox(width: 15),
                      SizedBox(width: 180, child: _paymentStatusDrop()),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 15,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _buildTextField(_cashCtrl, "كاش", width: 100, isNumber: true),
                      _buildTextField(_cardCtrl, "شبكة", width: 100, isNumber: true),
                      _buildTextField(_transferCtrl, "تحويل", width: 100, isNumber: true),
                      const SizedBox(width: 20),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        ),
                        onPressed: () => _saveStudent(db),
                        icon: const Icon(Icons.save),
                        label: const Text("حفظ البيانات", style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, {double? width, bool isNumber = false}) {
    return SizedBox(
      width: width,
      child: TextFormField(
        controller: ctrl,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        ),
        validator: (v) => (v == null || v.isEmpty) ? "مطلوب" : null,
      ),
    );
  }

  Widget _classDropdown() {
    if (_isLoadingClasses) return const LinearProgressIndicator();

    return DropdownButtonFormField<int>(
      value: _selectedClassIndex,
      isExpanded: true,
      hint: const Text("اختر الكورس / الشعبة"),
      decoration: const InputDecoration(border: OutlineInputBorder()),
      items: List.generate(_classesList.length, (i) =>
          DropdownMenuItem<int>(
            value: i,
            child: Text(_classesList[i].displayName, overflow: TextOverflow.ellipsis),
          ),
      ),
      onChanged: (val) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _selectedClassIndex = val);
        });
      },
    );
  }

  Widget _paymentStatusDrop() => DropdownButtonFormField<String>(
    value: _paymentStatus,
    decoration: const InputDecoration(labelText: "الحالة", border: OutlineInputBorder()),
    items: ['مدفوع بالكامل', 'أقساط'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) {
      if (v != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _paymentStatus = v);
        });
      }
    },
  );

  Widget _buildPriceBadge() {
    final price = (_selectedClassIndex != null) ? _classesList[_selectedClassIndex!].price : 0.0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.blue)),
      child: Column(
        children: [
          const Text("السعر", style: TextStyle(fontSize: 10)),
          Text("$price", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        ],
      ),
    );
  }

  Future<void> _saveStudent(AppDatabase db) async {
    if (!_formKey.currentState!.validate() || _selectedClassIndex == null) {
      _showSnackBar("يرجى إكمال البيانات واختيار الكورس");
      return;
    }

    final selectedClass = _classesList[_selectedClassIndex!];

    try {
      final cash = double.tryParse(_cashCtrl.text) ?? 0;
      final card = double.tryParse(_cardCtrl.text) ?? 0;
      final transfer = double.tryParse(_transferCtrl.text) ?? 0;
      final totalPaid = cash + card + transfer;

      await db.transaction(() async {
        // 1. إدخال الطالب
        await db.into(db.student).insert(StudentCompanion.insert(
          id: Value(_idController.text),
          n1: _n1.text,
          n2: _n2.text,
          n3: Value(_n3.text),
          n4: Value(_n4.text),
          gender: "M",
          phoneNumber: _phone.text,
          email: Value(_email.text),
          course: selectedClass.courseName,
          teacherId: selectedClass.teacherId,
          paymentStatus: Value(_paymentStatus),
        ));

        // 2. إدخال الإيرادات (تم تصحيح المسميات هنا)
        await db.into(db.revenue).insert(RevenueCompanion.insert(
          studentID: _idController.text,
          transactionDate: DateTime.now(),
          phoneNumber: _phone.text, // تم التغيير من phone_number
          coursepk: selectedClass.courseName,
          cash: Value(cash),
          posCard: Value(card), // تم التغيير من pos_card
          bankTransfer: Value(transfer), // تم التغيير من bank_transfer
        ));

        // 3. إدخال الديون (تم تصحيح المسميات هنا)
        if (_paymentStatus == 'أقساط') {
          await db.into(db.debts).insert(DebtsCompanion.insert(
            idStudent: _idController.text, // تم التغيير من id_student
            course: selectedClass.courseName,
            totalAmount: Value(selectedClass.price), // تم التغيير من total_amount
            amountPaid: Value(totalPaid), // تم التغيير من amount_paid
            balance: Value(selectedClass.price - totalPaid),
          ));
        }
      });

      _showSnackBar("تم الحفظ بنجاح", isError: false);
      _resetForm();
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _idController.clear(); _n1.clear(); _n2.clear(); _n3.clear(); _n4.clear(); _phone.clear();
    _cashCtrl.text = '0'; _cardCtrl.text = '0'; _transferCtrl.text = '0';
    setState(() => _selectedClassIndex = null);
  }

  Widget _buildStudentTable(AppDatabase db) {
    return StreamBuilder<List<StudentData>>(
      stream: db.select(db.student).watch(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final list = snapshot.data!;

        return Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
              columns: const [
                DataColumn(label: Text("الهوية")),
                DataColumn(label: Text("الاسم")),
                DataColumn(label: Text("الكورس")),
                DataColumn(label: Text("الحالة")),
                DataColumn(label: Text("إجراء")),
              ],
              rows: list.map((s) => DataRow(cells: [
                DataCell(Text(s.id ?? '')),
                DataCell(Text("${s.n1} ${s.n4 ?? ''}")),
                DataCell(Text(s.course)),
                DataCell(Text(s.paymentStatus ?? '')),
                DataCell(IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  // تم تصحيح طريقة استدعاء الحذف هنا باستخدام ..where
                  onPressed: () => (db.delete(db.student)..where((t) => t.id.equals(s.id!))).go(),
                )),
              ])).toList(),
            ),
          ),
        );
      },
    );
  }

  void _showSnackBar(String msg, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? Colors.red : Colors.green,
    ));
  }

  void _showError(String msg) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("خطأ في العملية"),
        content: Text(msg),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("إغلاق"))],
      ),
    );
  }
}








/*
class Addstudent extends ConsumerStatefulWidget {
  const Addstudent({super.key});

  @override
  ConsumerState<Addstudent> createState() => _AddstudentState();
}

class _AddstudentState extends ConsumerState<Addstudent> {

  @override
  void initState() {
    super.initState();
    // جلب البيانات عند تشغيل الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) => GetCourseTeachers());
  }

  final _sn1    = TextEditingController();
  final _sn2    = TextEditingController();
  final _sn3    = TextEditingController();
  final _sn4    = TextEditingController();
  final _sId    = TextEditingController();
  final _sPhone = TextEditingController();
  final _sEmail = TextEditingController();
  final _cost = TextEditingController();
  final _name_Teacher = TextEditingController();
  final _payment_status = TextEditingController();
  final _course =TextEditingController();
  final _pay_in_installments =TextEditingController();

  String? _gender ;


  // المابات



  Future<void> fetchAllData() async {
    final db = ref.read(databaseProvider);

    // 1. جلب بيانات الكورسات وتخزينها في البروفريدر
    final coursesList = await db.select(db.courses).get();
    ref.read(coursesMapProvider.notifier).state = {
      for (var item in coursesList) item.course: item
    };

    // 2. جلب بيانات المعلمين
    final teachersList = await db.select(db.teachers).get();
    ref.read(teachersMapProvider.notifier).state = {
      for (var item in teachersList) item.teacherId: item
    };

    // 3. جلب بيانات الشعب
    final classesList = await db.select(db.classes).get();
    ref.read(classesMapProvider.notifier).state = {
      for (var item in classesList) item.: item
    };
  }

    @override
  void dispose() {_cost.dispose();
    _sn1.dispose(); _sn2.dispose(); _sn3.dispose(); _sn4.dispose();
    _sId.dispose(); _sPhone.dispose(); _sEmail.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {


return Scaffold(
body: SizedBox.expand(
  child:  Padding(padding: EdgeInsetsGeometry.all(6) ,
 child: SingleChildScrollView(scrollDirection: Axis.vertical,child:  Container(decoration: Appstyle().card(),
 child: Column(textDirection:  TextDirection.rtl,
children: [
  Padding(padding: EdgeInsetsGeometry.all(16),
  child: Align(alignment: Alignment.centerRight,
    child:Container(decoration: Appstyle().cardCounterScreen(),
  width: 500,height: 600,
    child: Column(textDirection: TextDirection.rtl,
    children: [
     Padding(padding: EdgeInsetsGeometry.all(5) ,child:   _row([
        Allwidget().Box_1("الاسم الأول", _sn1),

        Allwidget().Box_1("الاسم الثاني", _sn2),

      ]),),

      const SizedBox(height: 10,),

    Padding(padding: EdgeInsetsGeometry.all(5),child: _row([
        Allwidget().Box_1("الاسم الثالث", _sn3),

        Allwidget().Box_1("الاسم الرابع", _sn4),
      ]), ),

      const SizedBox(height: 10,),
      Padding(padding: EdgeInsetsGeometry.all(10) ,
        child:_datePicker() ,),
      const SizedBox(height: 10,),
    Padding(padding: EdgeInsetsGeometry.all(10) ,child: _genderDrop(), ),

      Padding(padding: EdgeInsetsGeometry.all(5),child: _row([
        Allwidget().Box_1("رقم الهوية", _sId),

        Allwidget().Box_1("رقم الهاتف", _sPhone),

        Allwidget().Box_1("البريد الإلكتروني", _sEmail),
      ])),

    Padding(padding: EdgeInsetsGeometry.all(5) ,
    child: Allwidget().buildCustomDropdown<String>(label: "اختر المادة",
        value: _name_Teacher,
        dataMap:  ,
        itemLabelBuilder: itemLabelBuilder,
        onChanged: onChanged),
    ),

    Padding(padding: EdgeInsetsGeometry.all(5) ,
      child:    Allwidget().Box_1("المعلم", _name_Teacher),),
      Padding(padding: EdgeInsetsGeometry.all(5) ,
      child: _row([
        Allwidget().boxNumber("المبلغ", _cost),

        _paymentStatusDrop(),  //   هنا دروب الحالة يكون يا مسدد او غير مسدد

        Allwidget().boxNumber("مبلغ القسط", _pay_in_installments),
      ])
      ),

      Text("${_name_Teacher.text}"),
    ],
    ) ,
  ),
  ),),


],
),
),),),));

  }


  Widget _row(List<Widget> children) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      textDirection: TextDirection.rtl,
      children: children
          .expand((w) => [Expanded(child: w), const SizedBox(width: 5)])
          .toList()..removeLast(),
    ),
  );


  Widget _datePicker() {
    return TextField(
      readOnly: true,
      // ربط الحقل بـ Controller أو عرض القيمة من الـ Provider مباشرة
      controller: TextEditingController(text: ref.watch(birthDateProvider)),
      decoration: Appstyle().TextFieldBirthDate_Style("تاريخ الميلاد"),
      onTap: () async {
        // إظهار نافذة اختيار التاريخ
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1950), // بداية تاريخ الميلاد المتاح
          lastDate: DateTime.now(),   // لا يمكن اختيار تاريخ في المستقبل
        );

        if (pickedDate != null) {
          // تنسيق التاريخ ليظهر بشكل (السنة-الشهر-اليوم)
          String formattedDate = "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";

          // تحديث الحالة (State) في الـ Provider اللي عندك في ملف Riverpod.dart
          ref.read(birthDateProvider.notifier).state = formattedDate;
        }
      },
    );
  }


  Widget _genderDrop() => DropdownButtonFormField<String>(
    items: ['ذكر', 'أنثى'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) {
      _gender = v;
    },
    decoration: Appstyle().TextField_Style("الجنس"),
  );


  Widget _paymentStatusDrop() => DropdownButtonFormField<String>(
    value: ref.watch(selectPymantProvider), // ربط القيمة بالحالة المخزنة
    items: ['مسدد', 'أقساط']
        .map((v) => DropdownMenuItem(
      value: v,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Text(v),
      ),
    ))
        .toList(),
    onChanged: (v) {
      // تحديث الحالة عند الاختيار
      ref.read(selectPymantProvider.notifier).state = v;
    },
    decoration: Appstyle().TextField_Style("حالة السداد"),
  );


}


*/