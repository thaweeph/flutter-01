# สัปดาห์ที่ 4: ข้อมูลจริง: Model ฟอร์ม การบันทึก และอินเทอร์เน็ต

**เป้าหมาย:** ต่อยอดแอป 6 หน้าจาก[สัปดาห์ที่ 3](week03.md) ให้ใช้ **ข้อมูลจริง** คือ เก็บข้อมูลเป็น class (Model) ตรวจข้อมูลก่อนบันทึก บันทึกข้อมูลลงฐานข้อมูล SQLite ให้อยู่ถาวรแม้ปิดแอป และดึงข้อมูลจากอินเทอร์เน็ต ปิดท้ายด้วยมินิโปรเจกต์หน้า "เพื่อนร่วมชั้น" ที่โหลดรายชื่อจากเว็บ

| ขั้น | หัวข้อ                             | สิ่งที่ได้เรียน                                                                        |
| ---- | ---------------------------------- | -------------------------------------------------------------------------------------- |
| 16   | เก็บข้อมูลวิชาเป็น class (Model)   | `class`, field, constructor, โฟลเดอร์ `lib/models/`, `import '../...'`                 |
| 17   | ฟอร์มที่ตรวจข้อมูลก่อนบันทึก       | `Form`, `GlobalKey<FormState>`, `TextFormField`, `validator`, `int.tryParse`, `RegExp` |
| 18   | บันทึกโปรไฟล์ลงฐานข้อมูล SQLite    | `flutter pub add`, `sqflite`, `CREATE TABLE`, `Future`, `async`/`await`, `mounted`     |
| 19   | บันทึกรายการที่ต้องอ่าน            | `insert`, `query`, `update`, `delete`, `fromMap()`, `Checkbox`, `where`                |
| 20   | เพื่อนร่วมชั้นจากเน็ต (มินิโปรเจกต์) | `http.get`, `jsonDecode`, `fromJson()`, `statusCode`, `FutureBuilder`                  |

**เริ่มต้น:** เปิดโปรเจกต์ `myapp` เดิม ใช้โค้ดจาก[ขั้นที่ 15 ของสัปดาห์ที่ 3](week03.md#ขั้นที่-15-รายการที่ต้องอ่าน-มินิโปรเจกต์สัปดาห์ที่-3) ซึ่งมี 7 ไฟล์ คือ `main.dart` และ 6 ไฟล์ใน `pages/` (สัปดาห์นี้ **ไม่ต้องแก้** `main.dart` และ `image_page.dart`) ขั้นที่ 18 และ 20 ต้อง **ต่ออินเทอร์เน็ต** เพื่อติดตั้งแพ็กเกจและดึงข้อมูล

> ถ้าทำแบบฝึกหัดสัปดาห์ที่ 3 ไว้ เก็บไว้ได้เลย ยกเว้น `reading_list_page.dart` ซึ่งขั้นที่ 19 จะเขียนใหม่ทั้งไฟล์ (ข้อ 5 ที่ใช้ `List<bool>` จะถูกแทนด้วยวิธีที่ดีกว่า)

## ขั้นที่ 16: เก็บข้อมูลวิชาเป็น class (Model)

ตอนนี้วิชาเก็บเป็น `List<String>` มีแค่ชื่อ ถ้าอยากเก็บ **รหัสวิชา** และ **หน่วยกิต** ด้วย จะต้องมี List แยก 3 ตัวที่ต้องเรียงตรงกันตลอด (เหมือนปัญหา `items` กับ `done` ในแบบฝึกหัดข้อ 5 สัปดาห์ที่ 3) วิธีที่ดีกว่าคือสร้าง **class ของเราเอง** ที่รวมข้อมูลของวิชาหนึ่งวิชาไว้ด้วยกัน class ที่ใช้เก็บข้อมูลแบบนี้เรียกว่า **Model**

**ทำไมเรียน Model ก่อนฟอร์มและฐานข้อมูล?** เพราะต้องรู้ก่อนว่าข้อมูล 1 ชิ้นมีอะไรบ้างและเป็นชนิดอะไร แล้วจึงตรวจและบันทึกข้อมูลนั้นได้

| ขั้น  | คำถามที่ตอบ                     | ตัวอย่าง                                              |
| ----- | ------------------------------- | ----------------------------------------------------- |
| 16    | ข้อมูลมีอะไรบ้าง เป็นชนิดอะไร   | `name` เป็น `String`, `credits` เป็น `int`            |
| 17    | ค่าที่ผู้ใช้กรอกถูกต้องไหม      | ชื่อห้ามว่าง                                          |
| 18-19 | เก็บข้อมูลให้อยู่ถาวรอย่างไร    | 1 object = 1 แถว, 1 field = 1 คอลัมน์ ในตาราง         |
| 20    | รับข้อมูลจากอินเทอร์เน็ตอย่างไร | แปลง JSON เป็น object                                 |

> ขั้นที่ 17 และ 18 ยังไม่ได้ใช้ Model โดยตรง เพราะโปรไฟล์มีข้อมูลแค่ชุดเดียว เราจะสร้าง Model เพิ่มในขั้นที่ 19 (`ReadingItem`) และขั้นที่ 20 (`Friend`) ซึ่งมีข้อมูลหลายรายการ ขั้นนี้จึงฝึกเขียน class แบบง่ายที่สุดไว้ก่อน

```text
lib/
├── main.dart
├── models/                      ← โฟลเดอร์ใหม่
│   └── subject.dart             ← ไฟล์ใหม่
└── pages/
    ├── ...
    ├── list_page.dart           ← แก้
    └── subject_detail_page.dart ← แก้
```

### 16.1 สร้าง Model `lib/models/subject.dart`

คลิกขวาที่โฟลเดอร์ `lib` เลือก **New Folder** ตั้งชื่อ `models` แล้วสร้างไฟล์ `subject.dart` ในโฟลเดอร์นั้น

**โค้ดฉบับเต็มของ** `lib/models/subject.dart` (ไฟล์ใหม่)

```dart
class Subject {
  const Subject({
    required this.code,
    required this.name,
    required this.credits,
  });

  final String code; // รหัสวิชา
  final String name; // ชื่อวิชา
  final int credits; // หน่วยกิต
}
```

**อธิบาย**

- `class Subject` คือ "แม่พิมพ์" ของข้อมูลวิชา 1 วิชา ทุกวิชามี `code`, `name` และ `credits` เหมือนกัน แต่ค่าต่างกัน
- ตัวแปรใน class (`code`, `name`, `credits`) เรียกว่า **field**
- constructor เขียนแบบเดียวกับ Widget ที่ผ่านมา (`required this.ชื่อ`) ต่างกันแค่ไม่มี `super.key` เพราะ `Subject` ไม่ใช่ Widget
- ไฟล์นี้ **ไม่ต้อง** `import 'package:material_ui/...'` เพราะไม่ได้ใช้ Widget เลย มีแค่ `String` และ `int` ซึ่งเป็นของ Dart เอง
- ใส่ `const` หน้า constructor ได้ เพราะทุก field เป็น `final` ข้อมูลวิชาจึงเป็นค่าคงที่ได้

### 16.2 ใช้ `Subject` ใน `lib/pages/list_page.dart`

**โค้ดฉบับเต็มของ** `lib/pages/list_page.dart`

```dart
import 'package:material_ui/material_ui.dart';
import '../models/subject.dart';
import 'subject_detail_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  // ===== เปลี่ยน: จาก List<String> เป็น List<Subject> =====
  final List<Subject> subjects = const [
    Subject(code: 'CS101', name: 'การเขียนโปรแกรมเบื้องต้น', credits: 3),
    Subject(code: 'CS102', name: 'โครงสร้างข้อมูล', credits: 3),
    Subject(code: 'CS201', name: 'ฐานข้อมูล', credits: 3),
    Subject(code: 'CS202', name: 'การพัฒนาแอปพลิเคชันมือถือ', credits: 3),
    Subject(code: 'CS203', name: 'การออกแบบ UX/UI', credits: 2),
    Subject(code: 'CS204', name: 'เครือข่ายคอมพิวเตอร์', credits: 3),
  ];
  // ==========================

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
          final subject = subjects[index]; // ← หยิบวิชาที่ตำแหน่ง index มาเก็บไว้
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(subject.name),
              subtitle: Text('${subject.code} • ${subject.credits} หน่วยกิต'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectDetailPage(subject: subject),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง (`list_page.dart`)**

| จุดที่เปลี่ยน        | ก่อน (ขั้นที่ 14)                          | หลัง (ขั้นที่ 16)                                              |
| -------------------- | ------------------------------------------ | -------------------------------------------------------------- |
| `import`             | `material_ui`, `subject_detail_page`       | เพิ่ม `import '../models/subject.dart';`                       |
| ชนิดของ List         | `List<String>`                             | `List<Subject>`                                                |
| ข้อมูลแต่ละรายการ    | `'ฐานข้อมูล'` (ชื่ออย่างเดียว)              | `Subject(code: 'CS201', name: 'ฐานข้อมูล', credits: 3)`        |
| ใน `itemBuilder`     | ใช้ `subjects[index]` ตรง ๆ                | `final subject = subjects[index];` แล้วใช้ `subject.ชื่อfield` |
| `subtitle`           | `const Text('3 หน่วยกิต')` (ทุกวิชาเหมือนกัน) | `Text('${subject.code} • ${subject.credits} หน่วยกิต')`      |
| ส่งไปหน้ารายละเอียด  | ส่งชื่อวิชา (`String`)                       | ส่งทั้งวิชา (`Subject`)                                        |

ก่อน

```dart
import 'package:material_ui/material_ui.dart';
import 'subject_detail_page.dart';
```

```dart
  final List<String> subjects = const [
    'การเขียนโปรแกรมเบื้องต้น',
    'โครงสร้างข้อมูล',
    ...
  ];
```

```dart
        itemBuilder: (context, index) {
          return Card(
            ...
              title: Text(subjects[index]),
              subtitle: const Text('3 หน่วยกิต'),
              ...
                    builder: (context) =>
                        SubjectDetailPage(subject: subjects[index]),
```

หลัง

```dart
import 'package:material_ui/material_ui.dart';
import '../models/subject.dart'; // ← เพิ่ม
import 'subject_detail_page.dart';
```

```dart
  final List<Subject> subjects = const [ // ← เปลี่ยนชนิด
    Subject(code: 'CS101', name: 'การเขียนโปรแกรมเบื้องต้น', credits: 3), // ← เปลี่ยนทุกรายการ
    Subject(code: 'CS102', name: 'โครงสร้างข้อมูล', credits: 3),
    ...
  ];
```

```dart
        itemBuilder: (context, index) {
          final subject = subjects[index]; // ← เพิ่ม
          return Card(
            ...
              title: Text(subject.name), // ← เปลี่ยน
              subtitle: Text('${subject.code} • ${subject.credits} หน่วยกิต'), // ← เปลี่ยน
              ...
                    builder: (context) => SubjectDetailPage(subject: subject), // ← ส่งทั้งวิชา
```

> ตอนนี้ VS Code จะขีดเส้นแดงที่ `SubjectDetailPage(subject: subject)` เพราะหน้ารายละเอียดยังรับ `String` อยู่ ข้อ 16.3 จะแก้

### 16.3 รับ `Subject` ใน `lib/pages/subject_detail_page.dart`

**โค้ดฉบับเต็มของ** `lib/pages/subject_detail_page.dart`

```dart
import 'package:material_ui/material_ui.dart';
import '../models/subject.dart';

class SubjectDetailPage extends StatelessWidget {
  const SubjectDetailPage({super.key, required this.subject});

  final Subject subject; // ← เปลี่ยนจาก String เป็น Subject

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject.code),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.menu_book, size: 80, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              subject.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            // ===== เปลี่ยน: แสดงรหัสวิชาและหน่วยกิตจริง =====
            const SizedBox(height: 8),
            Text(
              'รหัสวิชา ${subject.code}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              '${subject.credits} หน่วยกิต',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            // ==========================
          ],
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง (`subject_detail_page.dart`)**

| จุดที่เปลี่ยน     | ก่อน (ขั้นที่ 14)            | หลัง (ขั้นที่ 16)                         |
| ----------------- | ---------------------------- | ----------------------------------------- |
| `import`          | `material_ui` บรรทัดเดียว    | เพิ่ม `import '../models/subject.dart';`  |
| ชนิดของ `subject` | `String`                     | `Subject`                                 |
| ชื่อบน `AppBar`   | `Text(subject)` (ชื่อวิชา)   | `Text(subject.code)` (รหัสวิชา)           |
| ชื่อวิชากลางจอ    | `Text(subject, ...)`         | `Text(subject.name, ...)`                 |
| หน่วยกิต          | `const Text('3 หน่วยกิต')`   | รหัสวิชา + `Text('${subject.credits} หน่วยกิต')` |

ก่อน

```dart
  final String subject;
  ...
        title: Text(subject),
  ...
            Text(
              subject,
              ...
            ),
            const SizedBox(height: 8),
            const Text(
              '3 หน่วยกิต',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
```

หลัง

```dart
  final Subject subject; // ← เปลี่ยนชนิด
  ...
        title: Text(subject.code), // ← เปลี่ยน
  ...
            Text(
              subject.name, // ← เปลี่ยน
              ...
            ),
            const SizedBox(height: 8),
            Text( // ← เอา const ออก
              'รหัสวิชา ${subject.code}', // ← เปลี่ยน
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4), // ← เพิ่มตั้งแต่บรรทัดนี้
            Text(
              '${subject.credits} หน่วยกิต',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ), // ← ถึงบรรทัดนี้
```

**อธิบาย**

- `'../models/subject.dart'` คือเส้นทางนับจากไฟล์ปัจจุบัน `..` แปลว่า "ถอยออกไป 1 โฟลเดอร์" จาก `lib/pages/` จึงไปที่ `lib/` แล้วเข้า `models/subject.dart`
- อ่านค่าใน object ด้วยจุด เช่น `subject.name` และ `subject.credits`
- `final subject = subjects[index];` เก็บวิชาไว้ในตัวแปรก่อน โค้ดข้างล่างจึงสั้นลงและอ่านง่ายกว่าเขียน `subjects[index]` ซ้ำหลายครั้ง
- `${subject.credits}` ต้องมีวงเล็บปีกกา เพราะมีจุด (เป็นนิพจน์) ถ้าเขียน `$subject.credits` Dart จะแทรกแค่ `$subject` แล้วต่อด้วยคำว่า `.credits`
- ส่ง `Subject` ทั้งก้อนไปหน้ารายละเอียด ถ้าวันหลังเพิ่ม field ใหม่ (เช่น ชื่ออาจารย์) ก็ไม่ต้องแก้ constructor ของหน้ารายละเอียดเลย

**ลองดู:** เปลี่ยน `credits` ของวิชาใดวิชาหนึ่งเป็น `'3'` (มีเครื่องหมายคำพูด) VS Code จะขีดเส้นแดงทันที เพราะ `credits` เป็น `int` ไม่ใช่ `String` นี่คือข้อดีของ Model คือ Dart ช่วยตรวจชนิดข้อมูลให้ (ลองเสร็จแล้วแก้กลับ)

## ขั้นที่ 17: ฟอร์มที่ตรวจข้อมูลก่อนบันทึก

ตอนนี้ถ้าลบชื่อในหน้าแก้ไขโปรไฟล์จนว่างแล้วกด "บันทึก" ชื่อในหน้าโปรไฟล์จะว่างตาม ขั้นนี้จะใช้ `Form` ตรวจข้อมูลก่อน ถ้าไม่ถูกต้องจะแสดงข้อความสีแดงใต้ช่อง และ **ไม่ยอมปิดหน้า**

**โค้ดฉบับเต็มของ** `lib/pages/edit_profile_page.dart`

```dart
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, required this.name, required this.major});

  final String name;
  final String major;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final formKey = GlobalKey<FormState>(); // ← เพิ่ม: กุญแจของฟอร์ม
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

  // ===== ส่วนที่เพิ่มใหม่: ตรวจฟอร์มก่อนส่งค่ากลับ =====
  void save() {
    final isValid = formKey.currentState!.validate();
    if (!isValid) return; // มีช่องที่ไม่ผ่าน ไม่ต้องปิดหน้า

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'major': majorController.text.trim(),
    });
  }
  // ==========================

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
        // ===== เปลี่ยน: ครอบ Column ด้วย Form =====
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อ-นามสกุล',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อ-นามสกุล';
                  }
                  if (value.trim().length < 3) {
                    return 'ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร';
                  }
                  return null; // null = ผ่าน
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: majorController,
                decoration: const InputDecoration(
                  labelText: 'ชั้นปีและสาขา',
                  prefixIcon: Icon(Icons.school),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชั้นปีและสาขา';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: save,
                  icon: const Icon(Icons.save),
                  label: const Text('บันทึก'),
                ),
              ),
            ],
          ),
        ),
        // ==========================
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน       | ก่อน (ขั้นที่ 14)                          | หลัง (ขั้นที่ 17)                                          |
| ------------------- | ------------------------------------------ | ---------------------------------------------------------- |
| ตัวแปรใน State      | controller 2 ตัว                           | เพิ่ม `final formKey = GlobalKey<FormState>();`            |
| ครอบ `Column`       | `Padding` > `Column`                       | `Padding` > `Form(key: formKey)` > `Column`                |
| ช่องพิมพ์           | `TextField`                                | `TextFormField` + `validator:`                             |
| เมื่อกดบันทึก       | `Navigator.pop(...)` ทันที                 | เรียกเมธอด `save()` ตรวจฟอร์มก่อน ผ่านแล้วจึง `pop`        |
| ค่าที่ส่งกลับ       | `nameController.text`                      | `nameController.text.trim()` (ตัดช่องว่างหัวท้าย)          |
| ช่องว่างแล้วกดบันทึก | ปิดหน้า ชื่อในโปรไฟล์ว่างตาม              | ข้อความสีแดงใต้ช่อง หน้าไม่ปิด                             |

ก่อน

```dart
class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController majorController;
```

```dart
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(...),
            ),
            ...
                onPressed: () {
                  Navigator.pop(context, {
                    'name': nameController.text,
                    'major': majorController.text,
                  });
                },
```

หลัง

```dart
class _EditProfilePageState extends State<EditProfilePage> {
  final formKey = GlobalKey<FormState>(); // ← เพิ่ม
  late TextEditingController nameController;
  late TextEditingController majorController;
```

```dart
  void save() { // ← เพิ่มเมธอด
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'major': majorController.text.trim(),
    });
  }
```

```dart
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form( // ← เพิ่ม Form ครอบ
          key: formKey,
          child: Column(
            children: [
              TextFormField( // ← เปลี่ยนจาก TextField
                controller: nameController,
                decoration: const InputDecoration(...),
                validator: (value) { // ← เพิ่ม
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อ-นามสกุล';
                  }
                  ...
                  return null;
                },
              ),
              ...
                  onPressed: save, // ← เปลี่ยน
```

> วิธีครอบด้วย `Form` แบบง่าย: คลิกที่คำว่า `Column` กด `Ctrl + .` เลือก **Wrap with widget...** แล้วพิมพ์ `Form` ทับคำว่า `widget` จากนั้นเพิ่ม `key: formKey,`

**อธิบาย**

- `Form` รวมช่องพิมพ์หลายช่องเป็นฟอร์มเดียว สั่งตรวจทุกช่องพร้อมกันได้
- `GlobalKey<FormState>` คือ "กุญแจ" ที่ใช้เข้าถึงฟอร์มจากที่อื่น (เช่น จากเมธอด `save()`) ต้องใส่ `key: formKey` ให้ `Form` ด้วย
- `TextFormField` คือ `TextField` ที่รู้จัก `Form` และมี `validator:` ใช้ได้
- `validator` รับข้อความในช่อง (`value`) แล้วคืนค่า:
  - **ข้อความ** (`String`) = ไม่ผ่าน ข้อความนี้จะแสดงเป็นสีแดงใต้ช่อง
  - **`null`** = ผ่าน
- `formKey.currentState!.validate()` สั่งให้ทุก `validator` ในฟอร์มทำงาน ถ้าทุกช่องผ่านจะได้ `true`
- `!` หลัง `currentState` บอก Dart ว่า "รับรองว่าไม่เป็น `null`" (เป็น `null` เฉพาะตอนลืมใส่ `key: formKey` ให้ `Form`)
- `value == null || value.trim().isEmpty` คือ "ไม่มีค่า **หรือ** มีแต่ช่องว่าง" `||` แปลว่า "หรือ" ถ้าข้างใดข้างหนึ่งจริง ทั้งหมดจะเป็นจริง
- `if (!isValid) return;` คือถ้าไม่ผ่านให้จบเมธอดตรงนี้เลย บรรทัด `Navigator.pop` ด้านล่างจึงไม่ทำงาน

**ลองดู:** ลบชื่อจนว่างแล้วกด "บันทึก" จะเห็นข้อความสีแดงและหน้าไม่ปิด ลองพิมพ์แค่ `ab` แล้วกดอีกครั้ง ข้อความจะเปลี่ยนเป็น "ต้องยาวอย่างน้อย 3 ตัวอักษร"

**ลองดู:** เพิ่ม `autovalidateMode: AutovalidateMode.onUserInteraction,` ใน `Form` (ต่อจาก `key: formKey,`) ข้อความสีแดงจะขึ้นและหายทันทีขณะพิมพ์ ไม่ต้องรอกดบันทึก

### ตัวอย่างเพิ่มเติม: ตรวจตัวเลขและอีเมล

ช่องชื่อตรวจแค่ "ว่างไหม" กับ "ยาวพอไหม" แต่ข้อมูลบางอย่างต้องตรวจ **รูปแบบ** ด้วย เช่น อายุต้องเป็นตัวเลข และอีเมลต้องมี `@` ตัวอย่างนี้เป็นไฟล์แยกสำหรับฝึก **ไม่ต้องแก้** `edit_profile_page.dart` และไม่มีผลกับขั้นที่ 18

**สร้างไฟล์ใหม่** `lib/validate_example.dart`

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ValidateExamplePage(),
    ),
  );
}

class ValidateExamplePage extends StatefulWidget {
  const ValidateExamplePage({super.key});

  @override
  State<ValidateExamplePage> createState() => _ValidateExamplePageState();
}

class _ValidateExamplePageState extends State<ValidateExamplePage> {
  final formKey = GlobalKey<FormState>();
  final ageController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    ageController.dispose();
    emailController.dispose();
    super.dispose();
  }

  // ===== ตรวจตัวเลข =====
  String? validateAge(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'กรุณากรอกอายุ';
    }
    final age = int.tryParse(text); // แปลงไม่ได้จะได้ null
    if (age == null) {
      return 'อายุต้องเป็นตัวเลขจำนวนเต็ม เช่น 20';
    }
    if (age < 15 || age > 100) {
      return 'อายุต้องอยู่ระหว่าง 15 ถึง 100 ปี';
    }
    return null; // null = ผ่าน
  }

  // ===== ตรวจอีเมล =====
  String? validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'กรุณากรอกอีเมล';
    }
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailPattern.hasMatch(text)) {
      return 'รูปแบบอีเมลไม่ถูกต้อง เช่น somchai@example.com';
    }
    return null;
  }

  void save() {
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;

    final age = int.parse(ageController.text.trim()); // ผ่าน validator แล้ว แปลงได้แน่นอน
    final email = emailController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('ข้อมูลถูกต้อง: อายุ $age ปี อีเมล $email')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ตัวอย่างตรวจข้อมูล'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'อายุ (ปี)',
                  prefixIcon: Icon(Icons.cake),
                  border: OutlineInputBorder(),
                ),
                validator: validateAge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: validateEmail,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: save,
                  icon: const Icon(Icons.check),
                  label: const Text('ตรวจข้อมูล'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

ไฟล์นี้มี `main()` ของตัวเอง จึงรันแยกจากแอปหลักได้ หยุดแอปเดิมก่อน แล้วรันคำสั่งนี้ในเทอร์มินัล

```bash
flutter run -d chrome -t lib/validate_example.dart
```

**ลองพิมพ์ค่าเหล่านี้แล้วกด "ตรวจข้อมูล"**

| ช่อง  | พิมพ์                 | ผลที่ได้                                        |
| ----- | --------------------- | ----------------------------------------------- |
| อายุ  | (ว่าง)                | กรุณากรอกอายุ                                   |
| อายุ  | `abc` หรือ `20.5`     | อายุต้องเป็นตัวเลขจำนวนเต็ม เช่น 20             |
| อายุ  | `5` หรือ `-20`        | อายุต้องอยู่ระหว่าง 15 ถึง 100 ปี               |
| อายุ  | `20`                  | ผ่าน                                            |
| อีเมล | (ว่าง)                | กรุณากรอกอีเมล                                  |
| อีเมล | `somchai`             | รูปแบบอีเมลไม่ถูกต้อง (ไม่มี `@`)               |
| อีเมล | `somchai@example`     | รูปแบบอีเมลไม่ถูกต้อง (ไม่มีจุดหลัง `@`)        |
| อีเมล | `somchai@example.com` | ผ่าน                                            |

**อธิบาย: การตรวจตัวเลข**

- ค่าในช่องพิมพ์เป็น `String` เสมอ แม้จะพิมพ์ `20` จึงต้องแปลงเป็น `int` ก่อนเปรียบเทียบด้วย `<` หรือ `>`
- `int.tryParse(text)` แปลงข้อความเป็นจำนวนเต็ม ถ้าแปลงไม่ได้จะได้ `null` ส่วน `int.parse(text)` ถ้าแปลงไม่ได้จะเกิด error จึงใช้ `tryParse` ตอนตรวจ และใช้ `parse` ใน `save()` หลังตรวจผ่านแล้ว
- ตรวจเรียงตามลำดับ: ว่างไหม → เป็นตัวเลขไหม → อยู่ในช่วงไหม
- ถ้ารับทศนิยมด้วย เช่น เกรดเฉลี่ย `3.25` ให้ใช้ `double.tryParse(text)` แทน
- `keyboardType: TextInputType.number` แค่ให้มือถือแสดงแป้นตัวเลข **ไม่ได้ตรวจข้อมูลให้** ผู้ใช้ยังวางข้อความหรือพิมพ์ตัวอักษรจากคีย์บอร์ดคอมพิวเตอร์ได้ จึงต้องมี `validator` เสมอ

**อธิบาย: การตรวจอีเมล**

- `RegExp` (Regular Expression) คือ "แม่แบบ" ของข้อความ `hasMatch(text)` ได้ `true` ถ้าข้อความตรงกับแม่แบบ
- `r'...'` คือ raw string ให้ Dart อ่าน `\` และ `$` เป็นตัวอักษรธรรมดา ถ้าลืม `r` แม่แบบจะผิด

| ส่วนของแม่แบบ | ความหมาย                                                | ตรงกับ    |
| ------------- | ------------------------------------------------------- | --------- |
| `^`           | เริ่มต้นข้อความ                                         |           |
| `[^@\s]+`     | ตัวอักษรอะไรก็ได้ที่ไม่ใช่ `@` หรือช่องว่าง 1 ตัวขึ้นไป | `somchai` |
| `@`           | เครื่องหมาย `@`                                         | `@`       |
| `[^@\s]+`     | ชื่อโดเมน                                               | `example` |
| `\.`          | จุด (ต้องมี `\` นำหน้า เพราะ `.` เฉย ๆ แปลว่าตัวอะไรก็ได้) | `.`   |
| `[^@\s]+`     | ส่วนท้ายของโดเมน                                        | `com`     |
| `$`           | จบข้อความ                                               |           |

- แม่แบบนี้ตรวจแค่ **รูปแบบ** ไม่ได้บอกว่าอีเมลนั้นมีอยู่จริง แอปจริงจะส่งลิงก์หรือรหัสไปให้ยืนยันทางอีเมล

**อธิบาย: การแยก validator เป็นเมธอด**

- `validator: validateAge` ส่งชื่อเมธอดไปโดย **ไม่มีวงเล็บ** เหมือน `onPressed: save` ใช้แทน `validator: (value) { ... }` ได้ ทำให้ `build()` สั้นลง
- `String?` หน้าชื่อเมธอดแปลว่าคืนได้ทั้งข้อความ (ไม่ผ่าน) และ `null` (ผ่าน)
- `value?.trim() ?? ''` คือถ้า `value` เป็น `null` ให้ใช้ข้อความว่างแทน

> ฝึกเสร็จแล้วลบ `lib/validate_example.dart` ได้ แล้วรันแอปหลักด้วย `flutter run` ตามเดิมก่อนไปขั้นที่ 18

## ขั้นที่ 18: บันทึกโปรไฟล์ลงฐานข้อมูล SQLite

สัปดาห์ที่ 3 เราเห็นแล้วว่ากด `R` (Hot Restart) แล้วชื่อที่แก้และจำนวนถูกใจกลับเป็นค่าเดิม เพราะ state อยู่แค่ในหน่วยความจำ ขั้นนี้จะบันทึกข้อมูลลง **SQLite** ซึ่งเป็นฐานข้อมูลขนาดเล็กที่อยู่ในเครื่องของผู้ใช้เอง ไม่ต้องมีเซิร์ฟเวอร์ ข้อมูลจึงยังอยู่แม้ปิดแอป

SQLite เก็บข้อมูลเป็น **ตาราง (table)** เหมือนตารางใน Excel สัปดาห์นี้ใช้ 2 ตาราง

```text
ไฟล์ฐานข้อมูล myapp.db

ตาราง profile (ขั้นที่ 18) มีแถวเดียวเสมอ
| id | name        | major                  | likes |
| 1  | สมชาย ใจดี   | นักศึกษาชั้นปีที่ 2 ...     | 3     |

ตาราง reading_items (ขั้นที่ 19) 1 แถว = 1 เรื่อง
| id | title             | done |
| 1  | ทบทวน Widget tree | 1    |   ← 1 = อ่านแล้ว
| 2  | อ่านเรื่อง setState  | 0    |   ← 0 = ยังไม่อ่าน
```

```text
lib/
├── main.dart
├── database/                    ← โฟลเดอร์ใหม่
│   └── app_database.dart        ← ไฟล์ใหม่: เปิดฐานข้อมูลและสร้างตาราง
├── models/
│   └── subject.dart
└── pages/
    ├── home_page.dart           ← แก้
    └── ...
```

### 18.1 ติดตั้งแพ็กเกจ `sqflite`

1. **หยุดแอปที่รันอยู่** (กด `q` ในเทอร์มินัล หรือปุ่มสี่เหลี่ยมสีแดงใน VS Code)
2. เปิดเทอร์มินัลใน VS Code (`` Ctrl + ` ``) ให้อยู่ในโฟลเดอร์ `myapp` แล้วรันทีละบรรทัด

```bash
flutter pub add sqflite sqflite_common_ffi_web
dart run sqflite_common_ffi_web:setup
```

3. เปิด `pubspec.yaml` จะเห็น `sqflite` และ `sqflite_common_ffi_web` เพิ่มใต้ `dependencies:` ให้อัตโนมัติ (เลขเวอร์ชันขึ้นกับวันที่ติดตั้ง ไม่ต้องตรงกับเพื่อน)
4. เปิดโฟลเดอร์ `web` จะเห็นไฟล์ใหม่ 2 ไฟล์ คือ `sqlite3.wasm` และ `sqflite_sw.js` (อย่าลบ ถ้าใช้ Git ให้ commit ไปด้วย)

| แพ็กเกจ                  | หน้าที่                                                                        |
| ------------------------ | ------------------------------------------------------------------------------ |
| `sqflite`                | คำสั่งใช้งาน SQLite ใน Flutter (Android, iOS และ macOS ใช้ตัวนี้ตัวเดียวก็พอ)      |
| `sqflite_common_ffi_web` | ทำให้ `sqflite` ทำงานบน **Chrome** ได้ เพราะเบราว์เซอร์ไม่มี SQLite ในตัว            |

> **ทำไมต้องหยุดแอป:** แพ็กเกจที่คุยกับระบบ (เรียกว่า plugin) ใช้ Hot Reload หรือ Hot Restart ไม่ได้ ต้องรันแอปใหม่ทั้งหมด ถ้าไม่ทำอาจเจอ `MissingPluginException`
>
> **รันบน Windows ได้ไหม:** ชุดแพ็กเกจนี้ใช้ได้กับ Chrome, Android, iOS และ macOS ถ้าเลือกรันเป็นแอป Windows จะเปิดฐานข้อมูลไม่ได้ ให้เลือก **Chrome** เหมือนทุกสัปดาห์

### 18.2 สร้างไฟล์ฐานข้อมูล `lib/database/app_database.dart`

สร้างโฟลเดอร์ `database` ใน `lib` แล้วสร้างไฟล์ `app_database.dart` ไฟล์นี้มีหน้าที่เปิดฐานข้อมูลและสร้างตาราง ทุกหน้าที่ต้องใช้ฐานข้อมูลจะเรียกผ่านไฟล์นี้

**โค้ดฉบับเต็มของ** `lib/database/app_database.dart` (ไฟล์ใหม่)

```dart
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class AppDatabase {
  static Future<Database>? _database; // ฐานข้อมูลที่เปิดไว้แล้ว เก็บไว้ใช้ซ้ำ

  // ทุกหน้าเรียกเมธอดนี้เพื่อขอใช้ฐานข้อมูล
  static Future<Database> open() {
    _database ??= _openDatabase(); // เปิดเฉพาะครั้งแรก
    return _database!;
  }

  static Future<Database> _openDatabase() {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb; // รันบน Chrome ให้ใช้ SQLite แบบเว็บ
    }
    return openDatabase('myapp.db', version: 1, onCreate: _createTables);
  }

  // ทำงานครั้งเดียว ตอนที่ในเครื่องยังไม่มีฐานข้อมูลนี้
  static Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE profile (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        major TEXT NOT NULL,
        likes INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE reading_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        done INTEGER NOT NULL
      )
    ''');

    // รายการตัวอย่าง (ใช้ในขั้นที่ 19)
    await db.insert('reading_items', {'title': 'ทบทวน Widget tree', 'done': 0});
    await db.insert('reading_items', {'title': 'อ่านเรื่อง setState', 'done': 0});
  }
}
```

**อธิบาย**

- **แพ็กเกจ (package)** คือโค้ดที่คนอื่นเขียนไว้ให้ใช้ ค้นหาได้ที่ [pub.dev](https://pub.dev) คำสั่ง `flutter pub add ชื่อแพ็กเกจ` จะดาวน์โหลดและเพิ่มชื่อลงใน `pubspec.yaml` ให้
- การอ่าน/เขียนฐานข้อมูลใช้เวลา (แม้จะสั้นมาก) คำสั่งเหล่านี้จึงคืนค่าเป็น **`Future`** แปลว่า "ค่าที่จะได้ในอนาคต" ต้องใช้ `await` เพื่อรอ และเมธอดที่มี `await` ต้องเป็น `async` (เหมือน `await Navigator.push` ในขั้นที่ 14)
- `Future<Database>` คือ "ในอนาคตจะได้ฐานข้อมูล" ส่วน `Future<void>` คือเมธอดที่ต้องรอ แต่ไม่ได้คืนค่าอะไร
- `static` คือของที่เป็นของ class โดยตรง เรียกใช้ด้วย `AppDatabase.open()` ได้เลย ไม่ต้องสร้าง object ก่อน ทุกหน้าจึงใช้ฐานข้อมูลตัวเดียวกัน
- `_database ??= _openDatabase()` คือ "ถ้า `_database` ยังเป็น `null` ให้เปิดฐานข้อมูลแล้วเก็บไว้" เรียก `open()` กี่ครั้งก็เปิดจริงแค่ครั้งแรก
- ชื่อที่ขึ้นต้นด้วย `_` ใช้ได้เฉพาะในไฟล์นี้ หน้าอื่นจึงเรียกได้แค่ `open()`
- `kIsWeb` เป็น `true` เมื่อรันบนเบราว์เซอร์ ถ้ารันบน Android หรือ iOS จะข้ามบรรทัดนี้ไป
- `openDatabase('myapp.db', ...)` เปิดฐานข้อมูลชื่อ `myapp.db` ถ้ายังไม่มีจะสร้างให้ แล้วเรียก `onCreate` เพื่อสร้างตาราง **ครั้งต่อไปจะไม่เรียก `onCreate` อีก**
- `'''...'''` คือข้อความหลายบรรทัด ข้างในเป็นภาษา **SQL** ซึ่งเป็นภาษาสำหรับสั่งฐานข้อมูล

| คำใน SQL                    | ความหมาย                                                   |
| --------------------------- | ---------------------------------------------------------- |
| `CREATE TABLE profile (...)` | สร้างตารางชื่อ `profile` ในวงเล็บคือรายชื่อคอลัมน์               |
| `TEXT`, `INTEGER`           | ชนิดข้อมูล: ข้อความ (`String`) และจำนวนเต็ม (`int`)            |
| `NOT NULL`                  | ห้ามเว้นว่าง                                                  |
| `PRIMARY KEY`               | คอลัมน์ที่ใช้ระบุแถว ห้ามซ้ำกัน                                  |
| `AUTOINCREMENT`             | ให้ฐานข้อมูลออกเลข `id` ให้เอง เพิ่มขึ้นเรื่อย ๆ และไม่ใช้เลขเดิมซ้ำ |

> **ไฟล์ `myapp.db` อยู่ที่ไหน?** ไม่ได้อยู่ในโฟลเดอร์โปรเจกต์ `myapp` แต่อยู่ในเครื่องที่รันแอป
> ถ้ารันบน **Chrome** ข้อมูลจะอยู่ในที่เก็บของเบราว์เซอร์ชื่อ **IndexedDB** (กด `F12` > **Application** > **IndexedDB** > `sqflite_databases`) จึงไม่มีไฟล์ให้เปิดใน File Explorer
> ถ้ารันบน **Android** จะเป็นไฟล์จริงที่ `/data/data/<ชื่อแพ็กเกจของแอป>/databases/myapp.db` ซึ่งแอปอื่นเปิดดูไม่ได้
>
> **แก้ตารางแล้วไม่มีอะไรเปลี่ยน?** เพราะ `onCreate` ทำงานแค่ตอนยังไม่มีฐานข้อมูล ระหว่างฝึก ถ้าสร้างตารางผิดให้แก้โค้ดแล้วเปลี่ยนชื่อไฟล์ เช่น `'myapp2.db'` แอปจะสร้างฐานข้อมูลใหม่ (ข้อมูลเดิมจะไม่ตามมา) ส่วนแอปจริงที่มีผู้ใช้แล้วจะเพิ่มเลข `version` และเขียน `onUpgrade` เพื่อแก้ตารางโดยข้อมูลไม่หาย

### 18.3 โหลดและบันทึกใน `lib/pages/home_page.dart`

ต่อจากโค้ดขั้นที่ 15 ให้แก้ 4 จุด

1. เพิ่ม `import` 2 บรรทัด
2. เพิ่ม `initState()` และเมธอด `loadProfile()`, `saveProfile()`
3. ปุ่มดินสอ: เรียก `saveProfile()` หลังรับค่ากลับ
4. ปุ่มถูกใจ: เรียก `saveProfile()` หลัง `setState`

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน     | ก่อน (ขั้นที่ 15)                          | หลัง (ขั้นที่ 18)                                                 |
| ----------------- | ------------------------------------------ | ----------------------------------------------------------------- |
| `import`          | `material_ui` + 4 หน้า                     | เพิ่ม `package:sqflite/sqflite.dart` และ `app_database.dart`      |
| ตอนเปิดหน้า       | ใช้ค่าเริ่มต้นในโค้ดเสมอ                   | `initState()` เรียก `loadProfile()` อ่านค่าที่เคยบันทึกไว้        |
| เมธอดใหม่         | —                                          | `loadProfile()` และ `saveProfile()` (เป็น `async`)                |
| กดถูกใจ           | `setState` อย่างเดียว                      | `setState` แล้ว `saveProfile()`                                   |
| แก้ไขโปรไฟล์เสร็จ | `setState` อย่างเดียว                      | `setState` แล้ว `saveProfile()`                                   |
| กด `R` / ปิดแอป   | ชื่อและจำนวนถูกใจกลับเป็นค่าเริ่มต้น       | **ยังอยู่**                                                       |

ก่อน

```dart
import 'package:material_ui/material_ui.dart';
import 'edit_profile_page.dart';
```

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี';
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';

  @override
  Widget build(BuildContext context) {
```

```dart
              if (result != null) {
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                });
              }
```

```dart
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
              },
```

หลัง

```dart
import 'package:material_ui/material_ui.dart';
import 'package:sqflite/sqflite.dart'; // ← เพิ่ม
import '../database/app_database.dart'; // ← เพิ่ม
import 'edit_profile_page.dart';
```

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี';
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';

  // ===== ส่วนที่เพิ่มใหม่: โหลดและบันทึกข้อมูล =====
  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final db = await AppDatabase.open();
    final rows = await db.query('profile');
    if (rows.isEmpty) return; // ยังไม่เคยบันทึก ใช้ค่าเริ่มต้นเดิม
    if (!mounted) return; // หน้าถูกปิดไปแล้ว ไม่ต้องทำต่อ
    setState(() {
      name = rows.first['name'] as String;
      major = rows.first['major'] as String;
      likes = rows.first['likes'] as int;
    });
  }

  Future<void> saveProfile() async {
    final db = await AppDatabase.open();
    await db.insert(
      'profile',
      {'id': 1, 'name': name, 'major': major, 'likes': likes},
      conflictAlgorithm: ConflictAlgorithm.replace, // มีแถว id 1 แล้ว ให้เขียนทับ
    );
  }
  // ==========================

  @override
  Widget build(BuildContext context) {
```

```dart
              if (result != null) {
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                });
                saveProfile(); // ← เพิ่ม
              }
```

```dart
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
                saveProfile(); // ← เพิ่ม
              },
```

**อธิบาย**

- `db.query('profile')` อ่านทุกแถวในตาราง `profile` ได้เป็น **List ของ Map** 1 Map คือ 1 แถว ชื่อ key คือชื่อคอลัมน์ เช่น `[{'id': 1, 'name': 'สมชาย ใจดี', 'major': '...', 'likes': 3}]`
- `rows.isEmpty` เป็น `true` ตอนเปิดแอปครั้งแรก เพราะยังไม่เคยบันทึก จึงจบเมธอดและใช้ค่าเริ่มต้นเดิม
- `rows.first['name'] as String` หยิบแถวแรก แล้วอ่านคอลัมน์ `name` ต้องบอกชนิดด้วย `as String` เพราะ Dart ไม่รู้ว่าแต่ละคอลัมน์เป็นชนิดอะไร **ชื่อคอลัมน์ต้องสะกดตรงกับใน `CREATE TABLE`**
- `db.insert('profile', {...})` เพิ่มแถวใหม่จาก Map
- เรามีโปรไฟล์เดียว จึงใช้ `'id': 1` เสมอ ครั้งแรกจะเพิ่มแถวใหม่ ครั้งต่อไป `id` ซ้ำ `ConflictAlgorithm.replace` สั่งให้ **เขียนทับแถวเดิม** ถ้าไม่ใส่จะเกิด error `UNIQUE constraint failed`
- `initState()` เป็น `async` ไม่ได้ จึงแยกงานโหลดไปไว้ในเมธอด `loadProfile()` แล้วเรียกจาก `initState()` อีกที หน้าจอจะแสดงค่าเริ่มต้นแวบหนึ่งก่อน แล้วค่อยเปลี่ยนเป็นค่าที่บันทึกไว้เมื่อโหลดเสร็จ
- `mounted` เป็น `true` ถ้าหน้านี้ยังเปิดอยู่ ระหว่างรอ `await` ผู้ใช้อาจปิดหน้าไปแล้ว ถ้าเรียก `setState` ตอนนั้นจะเกิด error จึงต้องเช็กก่อนทุกครั้งที่จะ `setState` หลัง `await`
- `saveProfile()` เรียกหลัง `setState` ได้เลยโดยไม่ต้อง `await` เพราะไม่ต้องรอให้บันทึกเสร็จก่อนทำอย่างอื่น

### 18.4 ใช้พอร์ตเดิมทุกครั้งที่รันบน Chrome

Chrome เก็บข้อมูลแยกตามพอร์ต ถ้าไม่ระบุ Flutter จะสุ่มพอร์ตใหม่ทุกครั้งที่รัน ปิดแล้วเปิดใหม่ข้อมูลจึงดูเหมือนหาย

**รันในเทอร์มินัล** ให้ใช้คำสั่งนี้แทน `flutter run`

```bash
flutter run -d chrome --web-port 8080
```

**รันด้วย `F5`** ให้สร้างไฟล์ `.vscode/launch.json` ในโฟลเดอร์ `myapp` (หรือเปิดแถบ **Run and Debug** แล้วกด **create a launch.json file** > **Dart & Flutter**) แล้วใส่ `args` ดังนี้

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "myapp",
      "request": "launch",
      "type": "dart",
      "args": ["--web-port", "8080"]
    }
  ]
}
```

**ลองดู:** กดถูกใจ 3 ครั้ง แก้ชื่อ แล้วกด `R` (Hot Restart) ชื่อและจำนวนถูกใจ **ยังอยู่** (ต่างจากสัปดาห์ที่ 3) จากนั้นลองปิดแอปแล้วรันใหม่ ข้อมูลก็ยังอยู่

**ลองดู:** เพิ่ม `debugPrint('$rows');` ใน `loadProfile()` ต่อจากบรรทัด `db.query` แล้วกด `R` ในเทอร์มินัลจะเห็นข้อมูลในตาราง เช่น `[{id: 1, name: สมชาย ใจดี, major: ..., likes: 3}]` (ลองเสร็จแล้วลบออก)

## ขั้นที่ 19: บันทึกรายการที่ต้องอ่าน

หน้ารายการที่ต้องอ่านมีข้อมูลหลายรายการ แต่ละรายการมีชื่อเรื่อง กับ อ่านแล้วหรือยัง ขั้นนี้จะ

1. สร้าง Model `ReadingItem` เก็บข้อมูลของ 1 เรื่องไว้ด้วยกัน (วิธีที่ดีกว่า `List<bool>` ในแบบฝึกหัดข้อ 5 สัปดาห์ที่ 3)
2. บันทึกลงตาราง `reading_items` ที่สร้างไว้แล้วในขั้นที่ 18 โดย **1 รายการ = 1 แถว**

งานพื้นฐานของฐานข้อมูลมี 4 อย่าง เรียกรวมว่า **CRUD** หน้านี้ใช้ครบทุกอย่าง

| งาน             | คำสั่งของ `sqflite` | คำสั่ง SQL ที่เกิดขึ้นจริง                          | ใช้ตอนไหน          |
| --------------- | ------------------- | ----------------------------------------------- | ------------------ |
| **C**reate เพิ่ม | `db.insert(...)`    | `INSERT INTO reading_items (title, done) ...`   | กดปุ่ม +            |
| **R**ead อ่าน   | `db.query(...)`     | `SELECT * FROM reading_items ORDER BY id`       | เปิดหน้า            |
| **U**pdate แก้  | `db.update(...)`    | `UPDATE reading_items SET done = ? WHERE id = ?` | ติ๊กอ่านแล้ว         |
| **D**elete ลบ   | `db.delete(...)`    | `DELETE FROM reading_items WHERE id = ?`        | กดปุ่มถังขยะ        |

### 19.1 สร้าง Model `lib/models/reading_item.dart`

**โค้ดฉบับเต็มของ** `lib/models/reading_item.dart` (ไฟล์ใหม่)

```dart
class ReadingItem {
  ReadingItem({required this.id, required this.title, this.done = false});

  final int id; // เลขประจำแถวในฐานข้อมูล
  final String title; // ชื่อเรื่อง
  bool done; // อ่านแล้วหรือยัง (เปลี่ยนได้ จึงไม่มี final)

  // สร้าง object จาก Map (1 แถว) ที่อ่านได้จากฐานข้อมูล
  factory ReadingItem.fromMap(Map<String, dynamic> map) {
    return ReadingItem(
      id: map['id'] as int,
      title: map['title'] as String,
      done: map['done'] == 1, // SQLite เก็บ 1/0 แปลงเป็น true/false
    );
  }
}
```

**เปรียบเทียบ (เทียบกับ** `subject.dart`**)**

| จุดที่ต่าง             | `Subject` (ขั้นที่ 16)        | `ReadingItem` (ขั้นที่ 19)                         |
| ---------------------- | ----------------------------- | -------------------------------------------------- |
| field เปลี่ยนได้ไหม    | ทุก field เป็น `final`        | `done` ไม่มี `final` เพราะต้องสลับอ่านแล้ว/ยังไม่อ่าน |
| `const` constructor    | มี                            | ไม่มี (มี field ที่เปลี่ยนได้ จึงเป็น `const` ไม่ได้) |
| ค่าเริ่มต้นของ field   | ทุกตัว `required`             | `this.done = false` ไม่ส่งมาก็ได้                  |
| เลขประจำแถว            | ไม่มี                         | `id` ใช้บอกฐานข้อมูลว่าจะแก้หรือลบแถวไหน            |
| สร้างจากฐานข้อมูล      | ไม่มี (ข้อมูลอยู่ในโค้ด)       | `ReadingItem.fromMap(...)`                         |

**อธิบาย**

- `id` จำเป็นเพราะชื่อเรื่องอาจซ้ำกันได้ ถ้าสั่งลบด้วยชื่อ รายการที่ชื่อเหมือนกันจะหายไปทั้งหมด
- `this.done = false` คือ field ที่มีค่าเริ่มต้น ถ้าไม่ส่งมา `done` จะเป็น `false` ให้เอง
- `factory ReadingItem.fromMap(...)` คือ **constructor อีกแบบ** ที่สร้าง `ReadingItem` จาก Map เรียกใช้ด้วย `ReadingItem.fromMap(row)` คำว่า `factory` แปลว่า constructor นี้สร้าง object ด้วยการ `return` เอง
- `Map<String, dynamic>` คือ Map ที่ key เป็น `String` ส่วนค่าเป็นชนิดอะไรก็ได้ (`dynamic`) เพราะ `title` เป็น `String` แต่ `id` เป็น `int`
- SQLite **ไม่มีชนิด `bool`** จึงเก็บเป็นตัวเลข `1` (จริง) และ `0` (เท็จ) ตอนอ่านใช้ `map['done'] == 1` แปลงกลับเป็น `true`/`false`

### 19.2 เขียน `lib/pages/reading_list_page.dart` ใหม่

**โค้ดฉบับเต็มของ** `lib/pages/reading_list_page.dart`

```dart
import 'package:material_ui/material_ui.dart';
import '../database/app_database.dart';
import '../models/reading_item.dart';

class ReadingListPage extends StatefulWidget {
  const ReadingListPage({super.key});

  @override
  State<ReadingListPage> createState() => _ReadingListPageState();
}

class _ReadingListPageState extends State<ReadingListPage> {
  final List<ReadingItem> items = []; // ← เปลี่ยน: เริ่มจาก List ว่าง แล้วโหลดทีหลัง
  final inputController = TextEditingController();
  bool loading = true; // ← กำลังโหลดอยู่หรือไม่

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  // ===== ส่วนที่เพิ่มใหม่: อ่านทุกแถวจากฐานข้อมูล =====
  Future<void> loadItems() async {
    final db = await AppDatabase.open();
    final rows = await db.query('reading_items', orderBy: 'id');
    if (!mounted) return;
    setState(() {
      for (final row in rows) {
        items.add(ReadingItem.fromMap(row));
      }
      loading = false;
    });
  }
  // ==========================

  // ===== เปลี่ยน: เพิ่มลงฐานข้อมูลก่อน แล้วค่อยแสดงบนจอ =====
  Future<void> addItem() async {
    final text = inputController.text.trim();
    if (text.isEmpty) return;
    inputController.clear();

    final db = await AppDatabase.open();
    final id = await db.insert('reading_items', {'title': text, 'done': 0});
    if (!mounted) return;
    setState(() {
      items.add(ReadingItem(id: id, title: text));
    });
  }

  // ===== เปลี่ยน: ลบจากจอ แล้วลบจากฐานข้อมูล =====
  Future<void> removeItem(int index) async {
    final item = items[index];
    setState(() {
      items.removeAt(index);
    });

    final db = await AppDatabase.open();
    await db.delete('reading_items', where: 'id = ?', whereArgs: [item.id]);
  }

  // ===== ส่วนที่เพิ่มใหม่: สลับอ่านแล้ว/ยังไม่อ่าน =====
  Future<void> toggleDone(int index) async {
    final item = items[index];
    setState(() {
      item.done = !item.done;
    });

    final db = await AppDatabase.open();
    await db.update(
      'reading_items',
      {'done': item.done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }
  // ==========================

  @override
  Widget build(BuildContext context) {
    final doneCount = items.where((item) => item.done).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการที่ต้องอ่าน'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: inputController,
                          decoration: const InputDecoration(
                            labelText: 'เพิ่มเรื่องที่ต้องอ่าน',
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => addItem(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filled(
                        onPressed: addItem,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
                Text('อ่านแล้ว $doneCount จาก ${items.length} รายการ'),
                const SizedBox(height: 8),
                Expanded(
                  child: items.isEmpty
                      ? const Center(
                          child: Text('ยังไม่มีรายการ ลองพิมพ์เพิ่มด้านบน'),
                        )
                      : ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              child: ListTile(
                                leading: Checkbox(
                                  value: item.done,
                                  onChanged: (_) => toggleDone(index),
                                ),
                                title: Text(
                                  item.title,
                                  style: TextStyle(
                                    decoration: item.done
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: item.done ? Colors.grey : null,
                                  ),
                                ),
                                onTap: () => toggleDone(index),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => removeItem(index),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน          | ก่อน (ขั้นที่ 15)                                 | หลัง (ขั้นที่ 19)                                                |
| ---------------------- | ------------------------------------------------- | ---------------------------------------------------------------- |
| `import`               | `material_ui` บรรทัดเดียว                         | เพิ่ม `app_database.dart` และ `reading_item.dart`                |
| ชนิดของ List           | `List<String>` มีข้อมูลตัวอย่างในโค้ด             | `List<ReadingItem>` เริ่มว่าง แล้วโหลดใน `initState()`           |
| ตัวแปรใหม่             | —                                                 | `bool loading`                                                   |
| เมธอดใหม่              | —                                                 | `loadItems()`, `toggleDone()`                                    |
| เพิ่มรายการ            | `setState` อย่างเดียว                             | `db.insert` ได้ `id` แล้ว `setState`                             |
| ลบรายการ               | `setState` อย่างเดียว                             | `setState` แล้ว `db.delete`                                      |
| ข้อความใต้ช่องพิมพ์    | `ทั้งหมด ${items.length} รายการ`                  | `อ่านแล้ว $doneCount จาก ${items.length} รายการ`                 |
| `leading` ของแถว       | `CircleAvatar` เลขลำดับ                           | `Checkbox` ติ๊กอ่านแล้ว                                          |
| แตะที่แถว              | ไม่มี                                             | สลับอ่านแล้ว/ยังไม่อ่าน ขีดฆ่าและเป็นสีเทา                       |
| ระหว่างโหลด            | —                                                 | `CircularProgressIndicator` วงกลมหมุนกลางจอ                      |
| กด `R` / ปิดแอป        | รายการที่เพิ่มหายหมด                              | **ยังอยู่** พร้อมสถานะอ่านแล้ว                                   |

ก่อน

```dart
class _ReadingListPageState extends State<ReadingListPage> {
  final List<String> items = ['ทบทวน Widget tree', 'อ่านเรื่อง setState'];
  final inputController = TextEditingController();
```

```dart
  void addItem() {
    final text = inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      items.add(text);
    });
    inputController.clear();
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }
```

```dart
      body: Column(
        ...
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(items[index]),
                          trailing: IconButton(...),
                        ),
```

หลัง

```dart
class _ReadingListPageState extends State<ReadingListPage> {
  final List<ReadingItem> items = []; // ← เปลี่ยน
  final inputController = TextEditingController();
  bool loading = true; // ← เพิ่ม
```

```dart
  Future<void> addItem() async { // ← เปลี่ยนเป็น async
    final text = inputController.text.trim();
    if (text.isEmpty) return;
    inputController.clear();

    final db = await AppDatabase.open(); // ← เพิ่ม
    final id = await db.insert('reading_items', {'title': text, 'done': 0}); // ← เพิ่ม
    if (!mounted) return; // ← เพิ่ม
    setState(() {
      items.add(ReadingItem(id: id, title: text)); // ← เปลี่ยน
    });
  }

  Future<void> removeItem(int index) async { // ← เปลี่ยนเป็น async
    final item = items[index]; // ← เพิ่ม: จำไว้ก่อนลบออกจาก List
    setState(() {
      items.removeAt(index);
    });

    final db = await AppDatabase.open(); // ← เพิ่ม
    await db.delete('reading_items', where: 'id = ?', whereArgs: [item.id]); // ← เพิ่ม
  }
```

```dart
      body: loading // ← เพิ่ม: ระหว่างโหลดแสดงวงกลมหมุน
          ? const Center(child: CircularProgressIndicator())
          : Column(
        ...
                                leading: Checkbox( // ← เปลี่ยน
                                  value: item.done,
                                  onChanged: (_) => toggleDone(index),
                                ),
                                title: Text(
                                  item.title, // ← เปลี่ยน
                                  style: TextStyle(...), // ← เพิ่ม: ขีดฆ่าเมื่ออ่านแล้ว
                                ),
                                onTap: () => toggleDone(index), // ← เพิ่ม
                                trailing: IconButton(...),
```

**อธิบาย**

- `db.query('reading_items', orderBy: 'id')` อ่านทุกแถว เรียงตาม `id` จากน้อยไปมาก (เรื่องที่เพิ่มก่อนอยู่บน)
- `for (final row in rows) { ... }` วนทีละแถว แล้วสร้าง `ReadingItem` เพิ่มเข้า `items`
- `db.insert(...)` คืนค่าเป็น `id` ที่ฐานข้อมูลออกให้ เราต้องเก็บไว้ใน `ReadingItem` เพื่อใช้แก้หรือลบแถวนี้ภายหลัง จึงต้อง `await` ให้ได้ `id` ก่อนแล้วค่อย `setState`
- `where: 'id = ?', whereArgs: [item.id]` คือ "เฉพาะแถวที่ `id` ตรงกับค่านี้" ค่าใน `whereArgs` จะไปแทนที่ `?`
- **ห้ามลืม `where`** ใน `update` และ `delete` ถ้าไม่ใส่จะแก้หรือลบ **ทุกแถว** ในตาราง
- อย่าต่อค่าลงในข้อความเอง เช่น `where: "title = '$text'"` เพราะถ้าผู้ใช้พิมพ์เครื่องหมาย `'` คำสั่งจะพัง และเปิดช่องให้แทรกคำสั่ง SQL เข้ามาได้ (เรียกว่า **SQL injection**) ใช้ `?` กับ `whereArgs` เสมอ
- `item.done ? 1 : 0` แปลง `bool` เป็นตัวเลขก่อนบันทึก (กลับด้านกับใน `fromMap`)
- `item.done = !item.done;` แก้ field ใน object ได้โดยตรง เพราะ `done` ไม่มี `final`
- แก้ทีละแถวแบบนี้ ฐานข้อมูลเขียนเฉพาะแถวที่เปลี่ยน ไม่ต้องบันทึกทั้ง List ใหม่ทุกครั้ง
- `items.where((item) => item.done)` คัดเฉพาะรายการที่ `done` เป็น `true` แล้ว `.length` นับจำนวน (เป็น `where` ของ List คนละตัวกับ `where:` ของฐานข้อมูล)
- `Checkbox` คือช่องติ๊ก `value` บอกว่าติ๊กอยู่หรือไม่ `onChanged` ทำงานเมื่อกด
- `CircularProgressIndicator` คือวงกลมหมุนบอกว่า "กำลังโหลด" ใช้ `loading ? A : B` เลือกว่าจะแสดงวงกลมหรือเนื้อหา
- รายการตัวอย่าง 2 รายการมาจาก `onCreate` ในขั้นที่ 18 ซึ่งทำงานครั้งเดียว ถ้าลบทิ้งแล้วเปิดแอปใหม่จะไม่กลับมาอีก

**ลองดู:** เพิ่มรายการ 2–3 อย่าง ติ๊กอ่านแล้ว 1 อย่าง ลบ 1 อย่าง แล้วกด `R` ทุกอย่างยังอยู่ตามที่แก้ไว้ (สัปดาห์ที่ 3 หายหมด)

**ลองดู:** เปลี่ยน `orderBy: 'id'` เป็น `orderBy: 'done, id'` แล้วกด `R` เรื่องที่ยังไม่อ่านจะขึ้นก่อน โดยไม่ต้องเขียนโค้ดเรียงลำดับเอง

## ขั้นที่ 20: เพื่อนร่วมชั้นจากอินเทอร์เน็ต (มินิโปรเจกต์สัปดาห์ที่ 4)

รวมทุกอย่างที่เรียนในสัปดาห์นี้: Model + `factory` constructor + `async`/`await` แล้วเพิ่มเรื่องใหม่คือ **JSON** กับ `http` สร้างหน้า "เพื่อนร่วมชั้น" ที่ **ดึงรายชื่อจากอินเทอร์เน็ต** โดยใช้ข้อมูลทดลองจาก [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) (เว็บที่ให้ข้อมูลปลอมไว้ฝึกเขียนโปรแกรม รายชื่อเป็นภาษาอังกฤษ)

ลองเปิด <https://jsonplaceholder.typicode.com/users> ในเบราว์เซอร์ก่อน จะเห็นข้อมูลแบบนี้ (ย่อไว้) รูปแบบนี้เรียกว่า **JSON** เป็นข้อความมาตรฐานสำหรับส่งข้อมูลระหว่างเว็บกับแอป หน้าตาเหมือน List และ Map ของ Dart

```json
[
  {
    "id": 1,
    "name": "Leanne Graham",
    "email": "Sincere@april.biz",
    "address": {
      "city": "Gwenborough"
    },
    "phone": "1-770-736-8031 x56442"
  }
]
```

```text
lib/
├── database/
│   └── app_database.dart
├── models/
│   ├── friend.dart              ← ไฟล์ใหม่
│   ├── reading_item.dart
│   └── subject.dart
└── pages/
    ├── friends_page.dart        ← ไฟล์ใหม่
    ├── home_page.dart           ← เพิ่มปุ่มที่ 4
    └── ...
```

### 20.1 ติดตั้งแพ็กเกจ `http` และสร้าง Model `lib/models/friend.dart`

หยุดแอป แล้วรันในเทอร์มินัล

```bash
flutter pub add http
```

**โค้ดฉบับเต็มของ** `lib/models/friend.dart` (ไฟล์ใหม่)

```dart
class Friend {
  const Friend({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  final String name;
  final String email;
  final String phone;
  final String city;

  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      city: json['address']['city'] as String, // city อยู่ใน address อีกชั้น
    );
  }
}
```

**อธิบาย**

- เลือกเก็บเฉพาะ field ที่จะใช้ ข้อมูลจริงมีมากกว่านี้ (เช่น `id`, `website`, `company`) แต่ไม่ต้องใส่ใน Model ทั้งหมด
- ชื่อ key ใน `json['...']` ต้องสะกดตรงกับข้อมูลจริงทุกตัวอักษร (`'name'` ไม่ใช่ `'Name'`)
- `json['address']['city']` อ่านค่าที่ซ้อนอยู่ข้างใน คือ "เข้าไปใน `address` แล้วเอา `city`"
- `fromJson` เขียนแบบเดียวกับ `fromMap` ในขั้นที่ 19 ต่างกันแค่ชื่อ เพราะ Map ตัวนี้มาจาก JSON ไม่ได้มาจากฐานข้อมูล
- Model นี้ไม่มี `id` เพราะเราแค่อ่านข้อมูลมาแสดง ไม่ได้แก้หรือลบ

### 20.2 สร้างหน้าใหม่ `lib/pages/friends_page.dart`

**โค้ดฉบับเต็มของ** `lib/pages/friends_page.dart` (ไฟล์ใหม่)

```dart
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import '../models/friend.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  late Future<List<Friend>> futureFriends;

  @override
  void initState() {
    super.initState();
    futureFriends = fetchFriends(); // เริ่มโหลดครั้งเดียวตอนเปิดหน้า
  }

  Future<List<Friend>> fetchFriends() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('โหลดข้อมูลไม่สำเร็จ (รหัส ${response.statusCode})');
    }

    final List<dynamic> data = jsonDecode(response.body);
    final List<Friend> friends = [];
    for (final entry in data) {
      friends.add(Friend.fromJson(entry));
    }
    return friends;
  }

  void reload() {
    setState(() {
      futureFriends = fetchFriends();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพื่อนร่วมชั้น'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'โหลดใหม่',
            onPressed: reload,
          ),
        ],
      ),
      body: FutureBuilder<List<Friend>>(
        future: futureFriends,
        builder: (context, snapshot) {
          // 1) กำลังโหลด
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2) โหลดไม่สำเร็จ
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: reload,
                      icon: const Icon(Icons.refresh),
                      label: const Text('ลองใหม่'),
                    ),
                  ],
                ),
              ),
            );
          }

          // 3) โหลดสำเร็จ
          final friends = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: friends.length,
            itemBuilder: (context, index) {
              final friend = friends[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(child: Text(friend.name[0])),
                  title: Text(friend.name),
                  subtitle: Text('${friend.email}\n${friend.city}'),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```

**เปรียบเทียบ (เทียบกับ** `reading_list_page.dart` **ขั้นที่ 19)**

| จุดที่ต่าง         | `reading_list_page.dart`                     | `friends_page.dart`                                      |
| ------------------ | -------------------------------------------- | -------------------------------------------------------- |
| ข้อมูลมาจาก        | ฐานข้อมูลในเครื่อง (`db.query`)              | อินเทอร์เน็ต (`http.get`)                                |
| ได้ข้อมูลเป็น      | List ของ Map ใช้ได้ทันที                     | ข้อความ JSON ต้องแปลงด้วย `jsonDecode(response.body)`    |
| สร้าง object       | `ReadingItem.fromMap(row)`                   | `Friend.fromJson(entry)`                                 |
| ระหว่างโหลด        | ตัวแปร `bool loading` + `setState` เอง       | `FutureBuilder` จัดการให้ (`ConnectionState.waiting`)    |
| ตอนเกิดข้อผิดพลาด  | ไม่มี (อ่านในเครื่องแทบไม่พลาด)              | แสดงไอคอน ข้อความ และปุ่ม "ลองใหม่"                      |
| แก้ไขข้อมูล        | เพิ่ม/ลบ/ติ๊กได้                             | อ่านอย่างเดียว                                           |

**อธิบาย**

- `import 'dart:convert';` นำเข้า `jsonDecode` ซึ่งเป็นของ Dart เอง (ไม่ต้อง `pub add`) นิยมเขียน `import 'dart:...'` ไว้บนสุดแล้วเว้น 1 บรรทัด
- `import 'package:http/http.dart' as http;` ตั้งชื่อเล่นให้แพ็กเกจว่า `http` เวลาเรียกต้องขึ้นต้นด้วย `http.` เช่น `http.get(...)` ทำให้รู้ชัดว่าคำสั่งนี้มาจากแพ็กเกจไหน
- `Uri.parse('https://...')` แปลงข้อความเป็นที่อยู่เว็บ (URL) ที่ `http.get` ใช้ได้
- `await http.get(url)` ส่งคำขอไปที่เว็บแล้วรอผลตอบกลับ (`response`)
  - `response.statusCode` คือรหัสผลลัพธ์ `200` = สำเร็จ, `404` = ไม่พบ, `500` = เซิร์ฟเวอร์มีปัญหา
  - `response.body` คือเนื้อหาที่ได้ (ข้อความ JSON)
- `jsonDecode(response.body)` แปลงข้อความ JSON เป็น List/Map ของ Dart แล้ววน `for` สร้าง `Friend` ทีละคน แบบเดียวกับ `loadItems()` ในขั้นที่ 19
- `throw Exception('...')` คือ "โยนข้อผิดพลาด" หยุดเมธอดทันทีแล้วส่งข้อผิดพลาดออกไป `FutureBuilder` จะรับไปแสดงเป็น `snapshot.error`
- `Future<List<Friend>>` คือ "ในอนาคตจะได้ List ของ `Friend`"
- **`FutureBuilder`** รับ `future` แล้วเรียก `builder` ใหม่ทุกครั้งที่สถานะเปลี่ยน `snapshot` บอกสถานะปัจจุบัน
  - `snapshot.connectionState == ConnectionState.waiting` = กำลังรอ
  - `snapshot.hasError` = เกิดข้อผิดพลาด อ่านได้จาก `snapshot.error`
  - `snapshot.data` = ข้อมูลที่ได้ ใช้ `!` เพราะถึงบรรทัดนี้แน่ใจแล้วว่ามีข้อมูล
- **สร้าง Future ใน `initState()` ไม่ใช่ใน `build()`** เพราะ `build()` ถูกเรียกบ่อยมาก ถ้าเขียน `future: fetchFriends()` ใน `build()` จะโหลดจากเน็ตใหม่ทุกครั้งที่หน้าจอวาดใหม่
- `reload()` สร้าง Future ใหม่ใน `setState` `FutureBuilder` จึงกลับไปสถานะรอแล้วโหลดใหม่
- `friend.name[0]` คือตัวอักษรตัวแรกของชื่อ ใช้แสดงใน `CircleAvatar`
- `'\n'` ในข้อความคือขึ้นบรรทัดใหม่ และ `isThreeLine: true` ให้ `ListTile` สูงพอสำหรับ `subtitle` 2 บรรทัด

### 20.3 โค้ดฉบับสมบูรณ์ของ `lib/pages/home_page.dart`

ต่อจากโค้ดขั้นที่ 18 ให้เพิ่ม `import 'friends_page.dart';` และปุ่มที่สี่ต่อจากปุ่มรายการที่ต้องอ่าน โค้ดด้านล่างรวมทุกอย่างของขั้นที่ 11–20 แล้ว

```dart
import 'package:material_ui/material_ui.dart';
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import 'edit_profile_page.dart';
import 'friends_page.dart'; // ← เพิ่มบรรทัดนี้
import 'image_page.dart';
import 'list_page.dart';
import 'reading_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี';
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final db = await AppDatabase.open();
    final rows = await db.query('profile');
    if (rows.isEmpty) return;
    if (!mounted) return;
    setState(() {
      name = rows.first['name'] as String;
      major = rows.first['major'] as String;
      likes = rows.first['likes'] as int;
    });
  }

  Future<void> saveProfile() async {
    final db = await AppDatabase.open();
    await db.insert(
      'profile',
      {'id': 1, 'name': name, 'major': major, 'likes': likes},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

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
              final result = await Navigator.push<Map<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditProfilePage(name: name, major: major),
                ),
              );
              if (result != null) {
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                });
                saveProfile();
              }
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
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
                saveProfile();
              },
              icon: const Icon(Icons.favorite, color: Colors.red),
              label: Text('ถูกใจ $likes'),
            ),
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
                    MaterialPageRoute(
                      builder: (context) => const ImagePage(),
                    ),
                  );
                },
                icon: const Icon(Icons.photo_library),
                label: const Text('รูปที่ชอบ'),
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
                      builder: (context) => const ListPage(),
                    ),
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
            // ===== ส่วนที่เพิ่มใหม่: ปุ่มไปหน้าเพื่อนร่วมชั้น =====
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FriendsPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.people),
                label: const Text('เพื่อนร่วมชั้น'),
              ),
            ),
            // ==========================
          ],
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน     | ก่อน (ขั้นที่ 18)                                   | หลัง (ขั้นที่ 20)                    |
| ----------------- | --------------------------------------------------- | ------------------------------------ |
| `import`          | `material_ui`, `sqflite`, `app_database` + 4 หน้า   | เพิ่ม `import 'friends_page.dart';`  |
| จำนวนปุ่มท้ายหน้า | 3 ปุ่ม                                              | 4 ปุ่ม (+ เพื่อนร่วมชั้น)            |
| ปุ่มใหม่ไปหน้า    | —                                                   | `FriendsPage` ไอคอน `Icons.people`   |
| ส่วนอื่นทั้งหมด   | state, โหลด/บันทึก, ปุ่มดินสอ, ถูกใจ, แสดง/ซ่อนกล่อง | เหมือนเดิม                           |

ก่อน

```dart
                icon: const Icon(Icons.checklist),
                label: const Text('รายการที่ต้องอ่าน'),
              ),
            ),
          ],
```

หลัง

```dart
                icon: const Icon(Icons.checklist),
                label: const Text('รายการที่ต้องอ่าน'),
              ),
            ),
            const SizedBox(height: 12), // ← เพิ่มตั้งแต่บรรทัดนี้ลงไป
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FriendsPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.people),
                label: const Text('เพื่อนร่วมชั้น'),
              ),
            ),
          ],
```

ไฟล์ `lib/main.dart` ใช้ของสัปดาห์ที่ 2 ได้เลย ไม่ต้องแก้

**ลองดู:** เปิดหน้าเพื่อนร่วมชั้น จะเห็นวงกลมหมุนแวบหนึ่งแล้วมีรายชื่อ 10 คน

**ลองดู (สำคัญ):** แก้ URL ใน `fetchFriends()` ให้ผิด เช่น `/userz` แล้วกดปุ่มโหลดใหม่ จะเห็นหน้าข้อผิดพลาด "รหัส 404" ลองปิด Wi-Fi แล้วกด "ลองใหม่" ก็จะเห็นหน้าข้อผิดพลาดเช่นกัน แอปที่ดีต้องรับมือกรณีเน็ตมีปัญหาได้เสมอ (ลองเสร็จแล้วแก้ URL กลับ)

### โครงสร้างโปรเจกต์ฉบับสมบูรณ์

```text
myapp/
├── lib/
│   ├── main.dart                    ← ตั้งค่าแอป ชี้ไปที่ HomePage (ไม่ได้แก้)
│   ├── database/                    ← ใหม่
│   │   └── app_database.dart        ← เปิดฐานข้อมูล SQLite และสร้างตาราง
│   ├── models/                      ← ใหม่: class เก็บข้อมูล
│   │   ├── subject.dart             ← วิชา (รหัส ชื่อ หน่วยกิต)
│   │   ├── reading_item.dart        ← เรื่องที่ต้องอ่าน (id ชื่อ อ่านแล้วหรือยัง) + fromMap
│   │   └── friend.dart              ← เพื่อน (ชื่อ อีเมล โทรศัพท์ เมือง) + fromJson
│   └── pages/
│       ├── home_page.dart           ← โปรไฟล์ บันทึกลง SQLite + ปุ่ม 4 ปุ่ม
│       ├── edit_profile_page.dart   ← ฟอร์มแก้ไข ตรวจข้อมูลก่อนบันทึก
│       ├── image_page.dart          ← รูปที่ชอบ 3 รูป (ไม่ได้แก้)
│       ├── list_page.dart           ← รายการวิชา (List<Subject>)
│       ├── subject_detail_page.dart ← รายละเอียดวิชา (รับ Subject)
│       ├── reading_list_page.dart   ← รายการที่ต้องอ่าน บันทึกลง SQLite ติ๊กอ่านแล้วได้
│       └── friends_page.dart        ← เพื่อนร่วมชั้นจากอินเทอร์เน็ต (ใหม่)
├── web/
│   ├── sqlite3.wasm                 ← ตัว SQLite สำหรับ Chrome (คำสั่ง setup สร้างให้)
│   └── sqflite_sw.js                ← ตัวช่วยรัน SQLite บน Chrome (คำสั่ง setup สร้างให้)
└── pubspec.yaml                     ← เพิ่ม sqflite, sqflite_common_ffi_web และ http
```

```text
HomePage ──push(name, major)──▶ EditProfilePage ──pop({name, major})──▶ HomePage ◀──โหลด/บันทึก──▶ SQLite (ตาราง profile)
HomePage ──push──▶ ImagePage
HomePage ──push──▶ ListPage ──push(Subject)──▶ SubjectDetailPage
HomePage ──push──▶ ReadingListPage ◀──โหลด/บันทึก──▶ SQLite (ตาราง reading_items)
HomePage ──push──▶ FriendsPage ◀──http.get── jsonplaceholder.typicode.com
```

**เปรียบเทียบ ภาพรวม ต้นสัปดาห์ - ท้ายสัปดาห์**

| หัวข้อ                | ต้นสัปดาห์ (ขั้นที่ 15)              | ท้ายสัปดาห์ (ขั้นที่ 20)                                    |
| --------------------- | ------------------------------------ | ----------------------------------------------------------- |
| จำนวนไฟล์ใน `lib/`    | 7                                    | 12 (เพิ่ม `models/` 3 ไฟล์ `app_database.dart` และ `friends_page.dart`) |
| จำนวนหน้า             | 6                                    | 7                                                           |
| แพ็กเกจที่ติดตั้งเพิ่ม | ไม่มี                                | `sqflite`, `sqflite_common_ffi_web`, `http`                 |
| รูปแบบข้อมูล          | `String` แยกกัน, `List<String>`      | Model: `Subject`, `ReadingItem`, `Friend`                   |
| ตรวจข้อมูลที่พิมพ์    | ไม่มี                                | `Form` + `validator`                                        |
| กด `R` / ปิดแอป       | ข้อมูลที่แก้และเพิ่มหายหมด           | โปรไฟล์และรายการที่ต้องอ่านยังอยู่ ในฐานข้อมูล SQLite        |
| ข้อมูลจากอินเทอร์เน็ต | มีแค่รูป (`NetworkImage`)            | ดึงข้อมูล JSON ด้วย `http.get` + `FutureBuilder`            |

## ปัญหาที่เจอบ่อย

| อาการ                                                                  | สาเหตุ                                                         | วิธีแก้                                                                         |
| ---------------------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `Target of URI doesn't exist: 'package:sqflite/...'`                   | ยังไม่ได้ติดตั้งแพ็กเกจ                                        | รัน `flutter pub add sqflite sqflite_common_ffi_web` (หรือ `http`) ในโฟลเดอร์ `myapp` |
| หน้ารายการที่ต้องอ่านหมุนค้าง และมี `error occurred while initializing the web worker` | ไม่มีไฟล์ `sqlite3.wasm` และ `sqflite_sw.js` ในโฟลเดอร์ `web` | รัน `dart run sqflite_common_ffi_web:setup` แล้วหยุดแอปและรันใหม่                |
| `databaseFactory not initialized`                                      | รันเป็นแอป Windows หรือลืม `if (kIsWeb) { ... }` ใน `app_database.dart` | รันบน Chrome และตรวจโค้ดขั้นที่ 18.2                                              |
| `no such table` หรือ `no such column`                                  | สะกดชื่อไม่ตรงกับ `CREATE TABLE` หรือแก้ตารางหลังสร้างฐานข้อมูลไปแล้ว | ตรวจตัวสะกด แล้วเปลี่ยนชื่อไฟล์เป็น `'myapp2.db'` เพื่อสร้างใหม่ (ขั้นที่ 18.2)     |
| `MissingPluginException`                                               | ติดตั้งแพ็กเกจแล้วใช้ Hot Reload/Hot Restart                   | หยุดแอปแล้วรันใหม่ทั้งหมด                                                       |
| `Target of URI doesn't exist: '../models/subject.dart'`                | เส้นทางผิด หรือสร้างโฟลเดอร์ `models` ไว้นอก `lib`             | ตรวจว่าไฟล์อยู่ที่ `lib/models/subject.dart`                                    |
| กดบันทึกแล้วไม่มีข้อความสีแดงทั้งที่ช่องว่าง                           | ใช้ `TextField` แทน `TextFormField` หรือไม่ได้ครอบด้วย `Form`  | เปลี่ยนเป็น `TextFormField` และครอบ `Column` ด้วย `Form(key: formKey, ...)`     |
| `Null check operator used on a null value` ตอนกดบันทึก                 | ลืมใส่ `key: formKey` ให้ `Form`                               | เพิ่ม `key: formKey,` ใน `Form`                                                 |
| ปิดแอปแล้วรันใหม่ ข้อมูลหาย (Chrome)                                   | Flutter สุ่มพอร์ตใหม่ Chrome จึงมองเป็นคนละเว็บ                | รันด้วย `--web-port 8080` (ขั้นที่ 18.4)                                        |
| `setState() called after dispose()`                                    | เรียก `setState` หลัง `await` ตอนหน้าถูกปิดไปแล้ว              | เพิ่ม `if (!mounted) return;` ก่อน `setState`                                   |
| `type 'Null' is not a subtype of type 'String'`                        | ชื่อ key ใน `fromJson` หรือ `fromMap` สะกดไม่ตรงกับข้อมูลจริง    | เทียบชื่อ key กับ JSON ในเบราว์เซอร์ หรือกับชื่อคอลัมน์ใน `CREATE TABLE`           |
| `ClientException: Failed to fetch` หรือ `SocketException`              | ไม่มีอินเทอร์เน็ต หรือ URL ผิด                                 | ตรวจเน็ต และลองเปิด URL ในเบราว์เซอร์                                           |
| หน้าเพื่อนร่วมชั้นโหลดใหม่ตลอด วงกลมหมุนไม่หยุด                         | เขียน `future: fetchFriends()` ไว้ใน `build()`                 | สร้าง Future ใน `initState()` เก็บไว้ในตัวแปร แล้วใช้ `future: futureFriends`   |
| แอป macOS โหลดข้อมูลจากเน็ตไม่ได้ (Chrome ได้)                         | macOS ต้องขออนุญาตใช้เน็ตก่อน                                  | เพิ่ม `com.apple.security.network.client` เป็น `true` ใน `macos/Runner/*.entitlements` |

## แบบฝึกหัดสัปดาห์ที่ 4

ทุกข้อให้แก้ต่อจากโค้ดฉบับสมบูรณ์ของขั้นที่ 20 (ลองทำเองก่อน แล้วค่อยดู[เฉลย](#เฉลยแบบฝึกหัดสัปดาห์ที่-4))

- [ ] **หน่วยกิตรวม:** ใน `list_page.dart` แสดงหน่วยกิตรวมของทุกวิชาบน `AppBar` เช่น "วิชาที่เรียน (17 หน่วยกิต)" คำใบ้: ใช้ `for` วนบวก `subject.credits`
- [ ] **ต้องมีนามสกุล:** ใน `edit_profile_page.dart` เพิ่มเงื่อนไขใน `validator` ของช่องชื่อ ถ้าไม่มีเว้นวรรค (มีแค่ชื่อ ไม่มีนามสกุล) ให้แสดง "กรุณากรอกทั้งชื่อและนามสกุล" คำใบ้: `value.contains(' ')`
- [ ] **คืนค่าเริ่มต้น:** ใน `home_page.dart` เพิ่มปุ่มบน `AppBar` (ต่อจากปุ่มดินสอ) กดแล้วลบข้อมูลโปรไฟล์ที่บันทึกไว้ และกลับเป็นชื่อ ชั้นปี และจำนวนถูกใจเริ่มต้น คำใบ้: `db.delete('profile')`
- [ ] **หน้ารายละเอียดเพื่อน:** สร้าง `friend_detail_page.dart` (โครงเหมือน `subject_detail_page.dart`) รับ `Friend` แล้วแสดงชื่อ อีเมล โทรศัพท์ และเมือง จากนั้นทำให้แตะที่เพื่อนใน `friends_page.dart` แล้วเปิดหน้านี้
- [ ] **ท้าทาย:** ใน `friends_page.dart` เพิ่มช่องค้นหาด้านบน พิมพ์แล้วแสดงเฉพาะเพื่อนที่ชื่อมีคำที่พิมพ์ (ไม่สนตัวพิมพ์เล็ก/ใหญ่) โดย **ไม่โหลดจากเน็ตใหม่** ทุกครั้งที่พิมพ์ คำใบ้: เก็บคำค้นใน state แล้วใช้ `where` กับ `toLowerCase()`

**คำถามทบทวน**

1. ทำไมการเก็บวิชาเป็น `List<Subject>` ดีกว่าเก็บ `List<String>` แยก 3 ตัว (ชื่อ รหัส หน่วยกิต)
2. `validator` คืนค่าอะไรเมื่อข้อมูลผ่าน และอะไรเมื่อไม่ผ่าน
3. `onCreate` ทำงานตอนไหน และถ้าแก้ `CREATE TABLE` หลังจากเคยรันแอปแล้ว ทำไมตารางไม่เปลี่ยน
4. SQLite เก็บ `ReadingItem` ตรง ๆ ไม่ได้ และไม่มีชนิด `bool` เราแก้ปัญหานี้อย่างไร
5. ทำไมแต่ละแถวต้องมี `id` และถ้าลืม `where` ใน `db.delete` จะเกิดอะไรขึ้น
6. `Future`, `async` และ `await` คืออะไร และทำไมการอ่านข้อมูลในเครื่องหรือจากเน็ตต้องใช้
7. ทำไมต้องสร้าง Future ใน `initState()` แทนการเขียน `future: fetchFriends()` ใน `build()`

## เฉลยแบบฝึกหัดสัปดาห์ที่ 4

> เฉลยเป็นแค่ **ตัวอย่างหนึ่ง** ถ้าเขียนต่างจากนี้แต่ทำงานได้ถูกต้องก็ใช้ได้ กด "ดูเฉลย" เพื่อเปิดดูทีละข้อ

### ข้อ 1: หน่วยกิตรวม

ดูเฉลย

แก้ `build()` ใน `lib/pages/list_page.dart`

ก่อน

```dart
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('วิชาที่เรียน'),
```

หลัง

```dart
  @override
  Widget build(BuildContext context) {
    int totalCredits = 0; // ← เพิ่มตั้งแต่บรรทัดนี้
    for (final subject in subjects) {
      totalCredits += subject.credits;
    } // ← ถึงบรรทัดนี้

    return Scaffold(
      appBar: AppBar(
        title: Text('วิชาที่เรียน ($totalCredits หน่วยกิต)'), // ← เอา const ออก
```

**อธิบาย**

- `totalCredits += subject.credits` คือบวกเพิ่ม เหมือน `totalCredits = totalCredits + subject.credits`
- `for (final subject in subjects)` วนทีละวิชาใน List เขียนแบบเดียวกับที่ใช้ใน `loadItems()` ขั้นที่ 19
- `Text` ต้องเอา `const` ออก เพราะมีตัวแปร `totalCredits`
- คำนวณใน `build()` ได้ เพราะ `ListPage` เป็น `StatelessWidget` ข้อมูลไม่เปลี่ยน ถ้าวันหลังเพิ่มวิชาใน List หน่วยกิตรวมจะเปลี่ยนตามเอง

### ข้อ 2: ต้องมีนามสกุล

ดูเฉลย

แก้ `validator` ของช่องชื่อใน `lib/pages/edit_profile_page.dart`

```dart
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อ-นามสกุล';
                  }
                  if (value.trim().length < 3) {
                    return 'ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร';
                  }
                  if (!value.trim().contains(' ')) { // ← เพิ่มตั้งแต่บรรทัดนี้
                    return 'กรุณากรอกทั้งชื่อและนามสกุล';
                  } // ← ถึงบรรทัดนี้
                  return null;
                },
```

**อธิบาย**

- `.contains(' ')` เป็น `true` ถ้าข้อความมีเว้นวรรค `!` หน้าสุดกลับค่า จึงแปลว่า "ถ้า **ไม่มี** เว้นวรรค"
- ต้อง `.trim()` ก่อน มิฉะนั้นพิมพ์ `สมชาย ` (มีเว้นวรรคต่อท้าย) ก็จะผ่าน
- `validator` ตรวจจากบนลงล่าง เจอเงื่อนไขแรกที่ไม่ผ่านก็ `return` ข้อความนั้นทันที ผู้ใช้จึงเห็นทีละปัญหา

### ข้อ 3: คืนค่าเริ่มต้น

ดูเฉลย

เพิ่มปุ่มใน `actions:` ของ `AppBar` ใน `lib/pages/home_page.dart` ต่อจากปุ่มดินสอ

```dart
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            ...
          ),
          IconButton( // ← เพิ่มตั้งแต่บรรทัดนี้
            icon: const Icon(Icons.restart_alt),
            tooltip: 'คืนค่าเริ่มต้น',
            onPressed: () async {
              final db = await AppDatabase.open();
              await db.delete('profile');
              if (!mounted) return;
              setState(() {
                name = 'สมชาย ใจดี';
                major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';
                likes = 0;
              });
            },
          ), // ← ถึงบรรทัดนี้
        ],
```

**อธิบาย**

- `db.delete('profile')` ไม่มี `where` จึงลบทุกแถวในตาราง `profile` ซึ่งเป็นสิ่งที่ต้องการในข้อนี้ (มีแค่แถวเดียว) ครั้งหน้าที่เปิดแอป `rows.isEmpty` จะเป็น `true` และใช้ค่าเริ่มต้น
- รายการที่ต้องอ่านไม่หาย เพราะอยู่คนละตาราง (`reading_items`)
- ต้องตั้งค่าใน `setState` ด้วย หน้าจอจึงเปลี่ยนทันที ไม่ต้องรอเปิดแอปใหม่

**ทำเพิ่ม (ไม่บังคับ):** ชื่อและชั้นปีเริ่มต้นเขียนซ้ำ 2 ที่ ให้ประกาศค่าคงที่ไว้บนสุดของไฟล์ (นอก class) เช่น `const defaultName = 'สมชาย ใจดี';` แล้วใช้ `defaultName` ทั้งสองที่ ถ้าจะเปลี่ยนชื่อเริ่มต้นจะได้แก้ที่เดียว

### ข้อ 4: หน้ารายละเอียดเพื่อน

ดูเฉลย

**โค้ดฉบับเต็มของ** `lib/pages/friend_detail_page.dart` (ไฟล์ใหม่)

```dart
import 'package:material_ui/material_ui.dart';
import '../models/friend.dart';

class FriendDetailPage extends StatelessWidget {
  const FriendDetailPage({super.key, required this.friend});

  final Friend friend;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(friend.name),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              child: Text(friend.name[0], style: const TextStyle(fontSize: 40)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            friend.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.email, color: Colors.blue),
            title: Text(friend.email),
          ),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.blue),
            title: Text(friend.phone),
          ),
          ListTile(
            leading: const Icon(Icons.location_city, color: Colors.blue),
            title: Text(friend.city),
          ),
        ],
      ),
    );
  }
}
```

แก้ `lib/pages/friends_page.dart` 2 จุด

```dart
import '../models/friend.dart';
import 'friend_detail_page.dart'; // ← เพิ่ม
```

```dart
                child: ListTile(
                  leading: CircleAvatar(child: Text(friend.name[0])),
                  title: Text(friend.name),
                  subtitle: Text('${friend.email}\n${friend.city}'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right), // ← เพิ่มตั้งแต่บรรทัดนี้
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FriendDetailPage(friend: friend),
                      ),
                    );
                  }, // ← ถึงบรรทัดนี้
                ),
```

**อธิบาย**

- ทำแบบเดียวกับ `SubjectDetailPage` ในขั้นที่ 16 ทุกอย่าง: รับ Model ทั้งก้อนผ่าน constructor แล้วอ่าน field ด้วยจุด
- หน้ารายละเอียด **ไม่ต้องโหลดจากเน็ตใหม่** เพราะได้ข้อมูลเพื่อนมาครบแล้วจากหน้ารายชื่อ
- ใช้ `ListView` แทน `Column` เพื่อให้เลื่อนได้ถ้าจอเล็ก (`ListView` รับ `children` ได้เหมือน `Column`)

### ข้อ 5 (ท้าทาย): ค้นหาเพื่อน

ดูเฉลย

แก้ `lib/pages/friends_page.dart` 2 จุด

1. เพิ่ม state เก็บคำค้น

```dart
class _FriendsPageState extends State<FriendsPage> {
  late Future<List<Friend>> futureFriends;
  String query = ''; // ← เพิ่ม
```

2. เปลี่ยน `body:` เป็น `Column` ที่มีช่องค้นหาอยู่บน และ `FutureBuilder` อยู่ใน `Expanded` แล้วกรองรายชื่อก่อนแสดง

```dart
      body: Column( // ← เพิ่ม Column ครอบ
        children: [
          Padding( // ← เพิ่มช่องค้นหา
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'ค้นหาชื่อ',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          Expanded( // ← ครอบ FutureBuilder ด้วย Expanded
            child: FutureBuilder<List<Friend>>(
              future: futureFriends,
              builder: (context, snapshot) {
                // ... ส่วน waiting และ hasError เหมือนเดิม ...

                final friends = snapshot.data! // ← เปลี่ยน: กรองก่อนแสดง
                    .where(
                      (friend) => friend.name
                          .toLowerCase()
                          .contains(query.toLowerCase()),
                    )
                    .toList();

                if (friends.isEmpty) { // ← เพิ่ม
                  return const Center(child: Text('ไม่พบเพื่อนที่ค้นหา'));
                }

                return ListView.builder(
                  // ... เหมือนเดิม ...
                );
              },
            ),
          ),
        ],
      ),
```

**อธิบาย**

- `onChanged` ทำงานทุกครั้งที่พิมพ์หรือลบตัวอักษร (ต่างจาก `onSubmitted` ที่ทำงานตอนกด Enter)
- `setState` ทำให้ `build()` ทำงานใหม่ แต่ `futureFriends` ยังเป็น Future ตัวเดิมที่โหลดเสร็จแล้ว `FutureBuilder` จึงใช้ข้อมูลเดิม **ไม่โหลดจากเน็ตใหม่** นี่คือเหตุผลที่ต้องสร้าง Future ใน `initState()` (ถ้าเขียนไว้ใน `build()` จะโหลดใหม่ทุกครั้งที่พิมพ์ 1 ตัวอักษร)
- `.toLowerCase()` แปลงเป็นตัวพิมพ์เล็กทั้งคู่ก่อนเทียบ พิมพ์ `lean` จึงเจอ `Leanne Graham`
- `.where(...).toList()` คัดเฉพาะเพื่อนที่ชื่อตรงเงื่อนไข แบบเดียวกับที่นับรายการที่อ่านแล้วในขั้นที่ 19
- `FutureBuilder` อยู่ใน `Column` ต้องครอบ `Expanded` ด้วยเหตุผลเดียวกับ `ListView` ในขั้นที่ 15

### เฉลยคำถามทบทวน

ดูเฉลย

1. ข้อมูลของวิชาหนึ่งอยู่ด้วยกันใน object เดียว ไม่ต้องคอยให้ List 3 ตัวเรียงตรงกัน (ลบหรือเพิ่มทีเดียวครบทุกค่า) ส่งไปหน้าอื่นได้ทั้งก้อน และ Dart ช่วยตรวจชนิดข้อมูลของแต่ละ field ให้ เช่น `credits` ต้องเป็น `int`
2. ผ่านคืน `null` ไม่ผ่านคืนข้อความ (`String`) ที่จะแสดงเป็นสีแดงใต้ช่อง `formKey.currentState!.validate()` จะได้ `true` ก็ต่อเมื่อทุก `validator` ในฟอร์มคืน `null`
3. ทำงานครั้งเดียวตอนที่ในเครื่องยังไม่มีฐานข้อมูลนั้น ถ้าเคยรันแล้วฐานข้อมูลมีอยู่แล้ว `onCreate` จึงไม่ทำงานอีกและตารางยังเป็นแบบเดิม ระหว่างฝึกให้เปลี่ยนชื่อไฟล์ฐานข้อมูล ส่วนแอปจริงให้เพิ่มเลข `version` แล้วเขียน `onUpgrade`
4. เก็บ 1 รายการเป็น 1 แถว แต่ละ field เป็น 1 คอลัมน์ ตอนบันทึกส่งเป็น Map และแปลง `done` เป็น `1` หรือ `0` ตอนโหลดทำย้อนกลับ: `db.query` ได้ List ของ Map แล้วใช้ `ReadingItem.fromMap` สร้าง object โดยแปลงด้วย `map['done'] == 1`
5. `id` ใช้ระบุว่าจะแก้หรือลบแถวไหน เพราะชื่อเรื่องอาจซ้ำกันได้ ถ้าลืม `where` ใน `db.delete` ข้อมูล **ทุกแถว** ในตารางจะถูกลบ
6. `Future` คือค่าที่จะได้ในอนาคต `await` คือรอให้ได้ค่านั้นก่อนแล้วค่อยทำบรรทัดถัดไป และฟังก์ชันที่ใช้ `await` ต้องเป็น `async` การอ่านข้อมูลในเครื่องหรือจากเน็ตใช้เวลา ถ้าให้แอปหยุดรอเฉย ๆ หน้าจอจะค้าง การใช้ `Future` ทำให้แอปยังตอบสนองได้ระหว่างรอ
7. `build()` ถูกเรียกใหม่ทุกครั้งที่หน้าจอต้องวาดใหม่ (เช่น `setState`, หมุนจอ) ถ้าสร้าง Future ใน `build()` จะส่งคำขอไปเว็บใหม่ทุกครั้ง เปลืองเน็ตและวงกลมหมุนไม่หยุด `initState()` ทำงานครั้งเดียวตอนเปิดหน้า จึงโหลดครั้งเดียว และจะโหลดใหม่เฉพาะตอนที่เราสั่ง (`reload()`)

## สรุป 4 สัปดาห์

| สัปดาห์ | สิ่งที่ทำได้                                                                |
| ------- | --------------------------------------------------------------------------- |
| 1       | สร้างหน้าจอด้วย Widget: `Scaffold`, `Text`, `Column`                        |
| 2       | จัดวาง ใส่รูป แยกไฟล์ และเปลี่ยนหน้าด้วย `Navigator`                        |
| 3       | ทำให้หน้าจอตอบสนองด้วย `StatefulWidget` + `setState` และส่งข้อมูลระหว่างหน้า |
| 4       | จัดข้อมูลเป็น Model ตรวจฟอร์ม บันทึกลงฐานข้อมูล SQLite และดึงข้อมูลจากอินเทอร์เน็ต |

ตอนนี้แอปโปรไฟล์ของเรามีครบทุกส่วนพื้นฐานของแอปจริงแล้ว ขั้นต่อไปที่น่าศึกษา เช่น เมนูด้านล่าง (`NavigationBar`) ธีมและโหมดมืด การแชร์ข้อมูลระหว่างหลายหน้าด้วย state management (เช่น `provider`) และการเก็บข้อมูลบนฐานข้อมูลออนไลน์
