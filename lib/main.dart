import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nawatdesktop/Screen/AddStudent.dart';
import 'package:nawatdesktop/Screen/Home.dart';
import 'package:nawatdesktop/Screen/Management.dart';
import 'package:nawatdesktop/StateManagment/Riverpod.dart';
import 'package:nawatdesktop/Style/AppStyle.dart';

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
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(screenHeightProvider.notifier).state = screenHeight;
      ref.read(screenWidthProvider.notifier).state = screenWidth;
    });

    return Scaffold(
      body: Row(
        children: [
          // ── القائمة الجانبية ──────────────────────────────────────────
          Container(
            width: screenWidth * 0.24,
            decoration: Appstyle().card(),
            child: ListView(
              children: [
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 0,
                  child: const Text("إضافة طالب"),
                ),
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 1,
                  child: const Text("شؤون المتدربين"),
                ),
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () =>
                  ref.read(navIndexProvider.notifier).state = 2,
                  child: const Text("الشؤون المالية"),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // ✅ FIX: IndexedStack must have exactly as many children as there
          //         are nav indices (0, 1, 2).  The original only had Home()
          //         which caused a RangeError when nav index was 1 or 2.
          Expanded(
            child: IndexedStack(
              index: ref.watch(navIndexProvider),
              children: [
                Addstudent(),
                // Home(),           // index 0 — إضافة طالب
                Management(),     // index 1 — شؤون المتدربين
                const _FinancialPlaceholder(), // index 2 — الشؤون المالية
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── مكان مؤقت للشؤون المالية ────────────────────────────────────────────────
class _FinancialPlaceholder extends StatelessWidget {
  const _FinancialPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "الشؤون المالية — قريباً",
        textDirection: TextDirection.rtl,
        style: TextStyle(fontSize: 18, color: Colors.grey),
      ),
    );
  }
}