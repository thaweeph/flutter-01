import 'package:material_ui/material_ui.dart';

import 'image_page.dart';
import 'list_page.dart'; // ← เพิ่มบรรทัดนี้
import 'edit_profile_page.dart';
import 'reading_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี'; // ← เพิ่ม
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์'; // ← เพิ่ม

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('โปรไฟล์ของฉัน'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'แก้ไขโปรไฟล์',
            onPressed: () async {
              // ← เพิ่ม async
              final result = await Navigator.push<Map<String, String>>(
                // ← รอรับค่ากลับ
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditProfilePage(name: name, major: major), // ← ส่งค่าไป
                ),
              );
              if (result != null) {
                // ← เพิ่มตั้งแต่บรรทัดนี้
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                });
              } // ← ถึงบรรทัดนี้
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/id/64/300/300',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              major,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 12), // ← เพิ่มตั้งแต่บรรทัดนี้
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
              },
              icon: const Icon(Icons.favorite, color: Colors.red),
              label: Text('ถูกใจ $likes'),
            ), // ← ถึงบรรทัดนี้
            const SizedBox(height: 24),
            Row(
              children: [
                const Text(
                  'ข้อมูลติดต่อ',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    setState(() {
                      showContact = !showContact;
                    });
                  },
                  icon: Icon(
                    showContact ? Icons.expand_less : Icons.expand_more,
                  ),
                ),
              ],
            ),
            if (showContact)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.email, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(child: Text('somchai.jaidee@example.com')),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.phone, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(child: Text('081-234-5678')),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(child: Text('กรุงเทพมหานคร')),
                      ],
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'งานอดิเรก',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('• เล่นฟุตบอล', style: TextStyle(fontSize: 16)),
            const Text('• ถ่ายรูป', style: TextStyle(fontSize: 16)),
            const Text('• เขียนโปรแกรม', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ImagePage()),
                  );
                },
                icon: const Icon(Icons.photo_library),
                label: const Text('รูปที่ชอบ'),
              ),
            ),
            // ===== ส่วนที่เพิ่มใหม่: ปุ่มไปหน้ารายการวิชา =====
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ListPage()),
                  );
                },
                icon: const Icon(Icons.list),
                label: const Text('วิชาที่เรียน'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReadingListPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.checklist),
                label: const Text('รายการที่ต้องอ่าน'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
