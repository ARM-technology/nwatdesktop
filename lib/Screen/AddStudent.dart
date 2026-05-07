import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nawatdesktop/Screen/Model/ModelClass.dart';
import 'package:nawatdesktop/StateManagment/AllWidget.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';
import '../DB/Database.dart';

class Addstudent extends ConsumerStatefulWidget {
  const Addstudent({super.key});

  @override
  ConsumerState<Addstudent> createState() => _AddstudentState();
}

class _AddstudentState extends ConsumerState<Addstudent> {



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
      child:    Allwidget().Box_1("المعلم", _name_Teacher),),
      Padding(padding: EdgeInsetsGeometry.all(5) ,
      child: _row([
        Allwidget().boxNumber("المبلغ", _cost),

        _paymentStatusDrop(),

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