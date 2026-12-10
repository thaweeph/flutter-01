import 'package:material_ui/material_ui.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  final List<String> subjects = const [
    'การเขียนโปรแกรมเบื้องต้น',
    'โครงสร้างข้อมูล',
    'ฐานข้อมูล',
    'การพัฒนาแอปพลิเคชันมือถือ',
    'การออกแบบ UX/UI',
    'เครือข่ายคอมพิวเตอร์',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('วิชาที่เรียน'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(subjects[index]),
              subtitle: const Text('3 หน่วยกิต'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('คุณเลือกวิชา ${subjects[index]}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
