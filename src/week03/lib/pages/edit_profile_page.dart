import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, required this.name, required this.major});

  final String name;
  final String major;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController majorController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    majorController = TextEditingController(text: widget.major);
  }

  @override
  void dispose() {
    nameController.dispose();
    majorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขโปรไฟล์'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'ชื่อ-นามสกุล',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: majorController,
              decoration: const InputDecoration(
                labelText: 'ชั้นปีและสาขา',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context, {
                    'name': nameController.text,
                    'major': majorController.text,
                  });
                },
                icon: const Icon(Icons.save),
                label: const Text('บันทึก'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
