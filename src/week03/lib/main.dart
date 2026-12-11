import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart'; // ← เพิ่มบรรทัดนี้

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile App', // ← เพิ่ม
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const HomePage(), // ← แทน Scaffold ทั้งก้อน
    );
  }
}
