import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift; // ضروري للـ Value
import 'package:nawatdesktop/DB/Database.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';

class FinancialManagementScreen extends ConsumerStatefulWidget {
  const FinancialManagementScreen({Key? key}) : super(key: key);

  @override
  _FinancialManagementScreenState createState() => _FinancialManagementScreenState();
}

class _FinancialManagementScreenState extends ConsumerState<FinancialManagementScreen> {
  final ScrollController _revenueScrollController = ScrollController();
  final ScrollController _expenseScrollController = ScrollController();

  @override
  void dispose() {
    _revenueScrollController.dispose();
    _expenseScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("نظام الإدارة المالية (إيرادات ومصروفات)")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. ملخص محاسبي ---
              _buildAccountingSummary(db),
              const SizedBox(height: 30),

              // --- 2. جدول الإيرادات (Revenue) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("سجل الإيرادات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () => _showRevenueDialog(context, db),
                    icon: const Icon(Icons.add),
                    label: const Text("إضافة إيراد جديد"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                  )
                ],
              ),
              const SizedBox(height: 10),
              _buildRevenueSection(db),

              const SizedBox(height: 40),

              // --- 3. جدول المصروفات (Expenses) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("سجل المصروفات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () => _showExpenseDialog(context, db),
                    icon: const Icon(Icons.add),
                    label: const Text("إضافة مصروف جديد"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                  )
                ],
              ),
              const SizedBox(height: 10),
              _buildExpensesSection(db),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // نوافذ الإضافة والتعديل (Dialogs)
  // ==========================================

  void _showRevenueDialog(BuildContext context, AppDatabase db, {RevenueData? existing}) {
    final isEdit = existing != null;
    final studentIdCtrl = TextEditingController(text: existing?.studentID ?? '');
    final courseCtrl = TextEditingController(text: existing?.coursepk ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phoneNumber ?? '');
    final cashCtrl = TextEditingController(text: existing?.cash?.toString() ?? '0');
    final transferCtrl = TextEditingController(text: existing?.bankTransfer?.toString() ?? '0');
    final cardCtrl = TextEditingController(text: existing?.posCard?.toString() ?? '0');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? "تعديل إيراد" : "إضافة إيراد جديد"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: studentIdCtrl, decoration: const InputDecoration(labelText: "رقم الطالب (StudentID)")),
              TextField(controller: courseCtrl, decoration: const InputDecoration(labelText: "رمز الكورس (CoursePK)")),
              TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: "رقم الجوال")),
              TextField(controller: cashCtrl, decoration: const InputDecoration(labelText: "المبلغ كاش (Cash)"), keyboardType: TextInputType.number),
              TextField(controller: transferCtrl, decoration: const InputDecoration(labelText: "تحويل بنكي (Transfer)"), keyboardType: TextInputType.number),
              TextField(controller: cardCtrl, decoration: const InputDecoration(labelText: "بطاقة/شبكة (POS Card)"), keyboardType: TextInputType.number),
              TextField(controller: notesCtrl, decoration: const InputDecoration(labelText: "ملاحظات")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () async {
              final cashVal = double.tryParse(cashCtrl.text) ?? 0.0;
              final transferVal = double.tryParse(transferCtrl.text) ?? 0.0;
              final cardVal = double.tryParse(cardCtrl.text) ?? 0.0;

              if (isEdit) {
                // تعديل
                await db.update(db.revenue).replace(RevenueData(
                  serialNumber: existing.serialNumber,
                  studentID: studentIdCtrl.text,
                  coursepk: courseCtrl.text,
                  phoneNumber: phoneCtrl.text,
                  transactionDate: existing.transactionDate, // نحافظ على التاريخ القديم
                  cash: cashVal,
                  bankTransfer: transferVal,
                  posCard: cardVal,
                  notes: notesCtrl.text,
                ));
              } else {
                // إضافة جديدة
                await db.into(db.revenue).insert(RevenueCompanion.insert(
                  studentID: studentIdCtrl.text,
                  coursepk: courseCtrl.text,
                  phoneNumber: phoneCtrl.text,
                  transactionDate: DateTime.now(),
                  cash: drift.Value(cashVal),
                  bankTransfer: drift.Value(transferVal),
                  posCard: drift.Value(cardVal),
                  notes: drift.Value(notesCtrl.text),
                ));
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text("حفظ"),
          )
        ],
      ),
    );
  }

  void _showExpenseDialog(BuildContext context, AppDatabase db, {Expense? existing}) {
    final isEdit = existing != null;
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final cashCtrl = TextEditingController(text: existing?.expenseCash?.toString() ?? '0');
    final transferCtrl = TextEditingController(text: existing?.expenseTransfer?.toString() ?? '0');
    final cardCtrl = TextEditingController(text: existing?.expenseCard?.toString() ?? '0');
    final notesCtrl = TextEditingController(text: existing?.expenseNotes ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? "تعديل مصروف" : "إضافة مصروف جديد"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: "وصف المصروف")),
              TextField(controller: cashCtrl, decoration: const InputDecoration(labelText: "المبلغ كاش"), keyboardType: TextInputType.number),
              TextField(controller: transferCtrl, decoration: const InputDecoration(labelText: "تحويل بنكي"), keyboardType: TextInputType.number),
              TextField(controller: cardCtrl, decoration: const InputDecoration(labelText: "بطاقة/شبكة"), keyboardType: TextInputType.number),
              TextField(controller: notesCtrl, decoration: const InputDecoration(labelText: "ملاحظات")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () async {
              final cashVal = double.tryParse(cashCtrl.text) ?? 0.0;
              final transferVal = double.tryParse(transferCtrl.text) ?? 0.0;
              final cardVal = double.tryParse(cardCtrl.text) ?? 0.0;

              if (isEdit) {
                // تعديل
                await db.update(db.expenses).replace(Expense(
                  serialNumber: existing.serialNumber,
                  description: descCtrl.text,
                  transactionDate: existing.transactionDate,
                  expenseCash: cashVal,
                  expenseTransfer: transferVal,
                  expenseCard: cardVal,
                  expenseNotes: notesCtrl.text,
                ));
              } else {
                // إضافة جديدة
                await db.into(db.expenses).insert(ExpensesCompanion.insert(
                  description: drift.Value(descCtrl.text),
                  transactionDate: drift.Value(DateTime.now()),
                  expenseCash: drift.Value(cashVal),
                  expenseTransfer: drift.Value(transferVal),
                  expenseCard: drift.Value(cardVal),
                  expenseNotes: drift.Value(notesCtrl.text),
                ));
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text("حفظ"),
          )
        ],
      ),
    );
  }

  // ==========================================
  // تصميم الأقسام والجداول
  // ==========================================

  Widget _buildAccountingSummary(AppDatabase db) {
    return StreamBuilder<List<RevenueData>>(
      stream: db.select(db.revenue).watch(),
      builder: (context, revSnapshot) {
        return StreamBuilder<List<Expense>>(
          stream: db.select(db.expenses).watch(),
          builder: (context, expSnapshot) {
            double totalRev = 0;
            double totalExp = 0;

            if (revSnapshot.hasData) {
              for (var r in revSnapshot.data!) {
                totalRev += (r.cash ?? 0) + (r.bankTransfer ?? 0) + (r.posCard ?? 0);
              }
            }
            if (expSnapshot.hasData) {
              for (var e in expSnapshot.data!) {
                totalExp += (e.expenseCash ?? 0) + (e.expenseTransfer ?? 0) + (e.expenseCard ?? 0);
              }
            }

            return Row(
              children: [
                _statCard("إجمالي الإيرادات", totalRev, Colors.green),
                _statCard("إجمالي المصروفات", totalExp, Colors.red),
                _statCard("صافي الربح", totalRev - totalExp, Colors.blue),
              ],
            );
          },
        );
      },
    );
  }

  Widget _statCard(String title, double value, Color color) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(border: Border(right: BorderSide(color: color, width: 5))),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 10),
              Text("${value.toStringAsFixed(2)} RY",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRevenueSection(AppDatabase db) {
    return StreamBuilder<List<RevenueData>>(
      stream: db.select(db.revenue).watch(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const LinearProgressIndicator();
        final data = snapshot.data!;

        return Scrollbar(
          controller: _revenueScrollController,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _revenueScrollController,
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text("سند")),
                DataColumn(label: Text("الطالب")),
                DataColumn(label: Text("الكورس")),
                DataColumn(label: Text("كاش")),
                DataColumn(label: Text("تحويل")),
                DataColumn(label: Text("شبكة")),
                DataColumn(label: Text("التاريخ")),
                DataColumn(label: Text("إجراءات")),
              ],
              rows: data.map((item) => DataRow(cells: [
                DataCell(Text(item.serialNumber.toString())),
                DataCell(Text(item.studentID)),
                DataCell(Text(item.coursepk)),
                DataCell(Text(item.cash?.toString() ?? "0")),
                DataCell(Text(item.bankTransfer?.toString() ?? "0")),
                DataCell(Text(item.posCard?.toString() ?? "0")),
                DataCell(Text(item.transactionDate.toString().split(' ')[0])),
                DataCell(Row(
                  children: [
                    IconButton( // زر التعديل
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showRevenueDialog(context, db, existing: item),
                    ),
                    IconButton( // زر الحذف
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => (db.delete(db.revenue)..where((t) => t.serialNumber.equals(item.serialNumber))).go(),
                    ),
                  ],
                )),
              ])).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildExpensesSection(AppDatabase db) {
    return StreamBuilder<List<Expense>>(
      stream: db.select(db.expenses).watch(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const LinearProgressIndicator();
        final data = snapshot.data!;

        return Scrollbar(
          controller: _expenseScrollController,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _expenseScrollController,
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text("سند")),
                DataColumn(label: Text("الوصف")),
                DataColumn(label: Text("كاش")),
                DataColumn(label: Text("تحويل")),
                DataColumn(label: Text("بطاقة")),
                DataColumn(label: Text("التاريخ")),
                DataColumn(label: Text("إجراءات")),
              ],
              rows: data.map((item) => DataRow(cells: [
                DataCell(Text(item.serialNumber.toString())),
                DataCell(Text(item.description ?? "")),
                DataCell(Text(item.expenseCash?.toString() ?? "0")),
                DataCell(Text(item.expenseTransfer?.toString() ?? "0")),
                DataCell(Text(item.expenseCard?.toString() ?? "0")),
                DataCell(Text(item.transactionDate?.toString().split(' ')[0] ?? "")),
                DataCell(Row(
                  children: [
                    IconButton( // زر التعديل
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showExpenseDialog(context, db, existing: item),
                    ),
                    IconButton( // زر الحذف
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => (db.delete(db.expenses)..where((t) => t.serialNumber.equals(item.serialNumber))).go(),
                    ),
                  ],
                )),
              ])).toList(),
            ),
          ),
        );
      },
    );
  }
}