
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import '../DB/Database.dart';


class TeacherManagementScreen extends ConsumerStatefulWidget {
  @override
  _TeacherManagementScreenState createState() => _TeacherManagementScreenState();
}

class _TeacherManagementScreenState extends ConsumerState<TeacherManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  // متحكمات الاسم الرباعي
  final _n1 = TextEditingController(); // الأول
  final _n4 = TextEditingController(); // الأخير
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _username = TextEditingController();
  final _pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: TextFormField(controller: _n1, decoration: InputDecoration(labelText: "الاسم الأول"))),
                          SizedBox(width: 10),
                          Expanded(child: TextFormField(controller: _n4, decoration: InputDecoration(labelText: "اللقب/العائلة"))),
                          SizedBox(width: 10),
                          Expanded(child: TextFormField(controller: _phone, decoration: InputDecoration(labelText: "رقم الهاتف"))),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(child: TextFormField(controller: _username, decoration: InputDecoration(labelText: "اسم المستخدم"))),
                          SizedBox(width: 10),
                          Expanded(child: TextFormField(controller: _pass, decoration: InputDecoration(labelText: "كلمة المرور"), obscureText: true)),
                          SizedBox(width: 10),
                          ElevatedButton(
                              onPressed: () async {
                                await db.into(db.teachers).insert(TeachersCompanion.insert(
                                  n1: _n1.text,
                                  n4: _n4.text,
                                  phoneNumber: _phone.text, // تم التعديل من phone_number إلى phoneNumber
                                  username: Value(_username.text), // الآن Value ستعمل بعد الاستيراد
                                  pass: Value(_pass.text),
                                  n2: Value(""),
                                  n3:  Value(""),
                                  // إذا كان هناك حقول أخرى مثل email:
                                  email: Value(_email.text),
                                ));

                                setState(() {});
                              },
                              child: Text("إضافة معلم")
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<Teacher>>(
                future: db.select(db.teachers).get(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                  return Card(
                    child: ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final teacher = snapshot.data![index];
                        return ListTile(
                          title: Text("${teacher.n1} ${teacher.n4}"),
                          subtitle: Text(teacher.phoneNumber),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: () async {
                                await (db.delete(db.teachers)..where((t) => t.teacherId.equals(teacher.teacherId))).go();
                                setState(() {});
                              }),
                            ],
                          ),
                        );
                      },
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
}