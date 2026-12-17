# สัปดาห์ที่ 4: ข้อมูลจริง: Model ฟอร์ม การบันทึก และอินเทอร์เน็ต

**เป้าหมาย:** ต่อยอดแอป 6 หน้าจาก[สัปดาห์ที่ 3](week03.md) ให้ใช้ **ข้อมูลจริง** คือ เก็บข้อมูลเป็น class (Model) ตรวจข้อมูลก่อนบันทึก บันทึกข้อมูลให้อยู่ถาวรแม้ปิดแอป และดึงข้อมูลจากอินเทอร์เน็ต ปิดท้ายด้วยมินิโปรเจกต์หน้า "เพื่อนร่วมชั้น" ที่โหลดรายชื่อจากเว็บ

| ขั้น | หัวข้อ                             | สิ่งที่ได้เรียน                                                                        |
| ---- | ---------------------------------- | -------------------------------------------------------------------------------------- |
| 16   | เก็บข้อมูลวิชาเป็น class (Model)   | `class`, field, constructor, โฟลเดอร์ `lib/models/`, `import '../...'`                 |
| 17   | ฟอร์มที่ตรวจข้อมูลก่อนบันทึก       | `Form`, `GlobalKey<FormState>`, `TextFormField`, `validator`                           |
| 18   | บันทึกโปรไฟล์ให้อยู่ถาวร           | `flutter pub add`, `shared_preferences`, `Future`, `async`/`await`, `mounted`          |
| 19   | บันทึกรายการที่ต้องอ่าน            | `toJson()`, `fromJson()`, `jsonEncode`, `jsonDecode`, `Checkbox`, `where`              |
| 20   | เพื่อนร่วมชั้นจากเน็ต (มินิโปรเจกต์) | `http.get`, `Uri.parse`, `statusCode`, `FutureBuilder`, `CircularProgressIndicator` |

**เริ่มต้น:** เปิดโปรเจกต์ `myapp` เดิม ใช้โค้ดจาก[ขั้นที่ 15 ของสัปดาห์ที่ 3](week03.md#ขั้นที่-15-รายการที่ต้องอ่าน-มินิโปรเจกต์สัปดาห์ที่-3) ซึ่งมี 7 ไฟล์ คือ `main.dart` และ 6 ไฟล์ใน `pages/` (สัปดาห์นี้ **ไม่ต้องแก้** `main.dart` และ `image_page.dart`) ขั้นที่ 18–20 ต้อง **ต่ออินเทอร์เน็ต** เพื่อติดตั้งแพ็กเกจและดึงข้อมูล

> ถ้าทำแบบฝึกหัดสัปดาห์ที่ 3 ไว้ เก็บไว้ได้เลย ยกเว้น `reading_list_page.dart` ซึ่งขั้นที่ 19 จะเขียนใหม่ทั้งไฟล์ (ข้อ 5 ที่ใช้ `List<bool>` จะถูกแทนด้วยวิธีที่ดีกว่า)

## ขั้นที่ 16: เก็บข้อมูลวิชาเป็น class (Model)

ตอนนี้วิชาเก็บเป็น `List<String>` มีแค่ชื่อ ถ้าอยากเก็บ **รหัสวิชา** และ **หน่วยกิต** ด้วย จะต้องมี List แยก 3 ตัวที่ต้องเรียงตรงกันตลอด (เหมือนปัญหา `items` กับ `done` ในแบบฝึกหัดข้อ 5 สัปดาห์ที่ 3) วิธีที่ดีกว่าคือสร้าง **class ของเราเอง** ที่รวมข้อมูลของวิชาหนึ่งวิชาไว้ด้วยกัน class ที่ใช้เก็บข้อมูลแบบนี้เรียกว่า **Model**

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

## ขั้นที่ 18: บันทึกโปรไฟล์ให้อยู่ถาวร

สัปดาห์ที่ 3 เราเห็นแล้วว่ากด `R` (Hot Restart) แล้วชื่อที่แก้และจำนวนถูกใจกลับเป็นค่าเดิม เพราะ state อยู่แค่ในหน่วยความจำ ขั้นนี้จะใช้แพ็กเกจ **`shared_preferences`** บันทึกข้อมูลเล็ก ๆ ลงในเครื่อง (บน Chrome คือ Local Storage ของเบราว์เซอร์) ข้อมูลจึงยังอยู่แม้ปิดแอป

### 18.1 ติดตั้งแพ็กเกจ `shared_preferences`

1. **หยุดแอปที่รันอยู่** (กด `q` ในเทอร์มินัล หรือปุ่มสี่เหลี่ยมสีแดงใน VS Code)
2. เปิดเทอร์มินัลใน VS Code (`` Ctrl + ` ``) ให้อยู่ในโฟลเดอร์ `myapp` แล้วพิมพ์

```bash
flutter pub add shared_preferences
```

3. เปิด `pubspec.yaml` จะเห็นบรรทัด `shared_preferences: ^เลขเวอร์ชัน` เพิ่มใต้ `dependencies:` ให้อัตโนมัติ (เลขเวอร์ชันขึ้นกับวันที่ติดตั้ง ไม่ต้องตรงกับเพื่อน)
4. รันแอปใหม่ด้วย `F5` หรือ `flutter run -d chrome --web-port 8080`

> **ทำไมต้องหยุดแอป:** แพ็กเกจที่คุยกับระบบ (เรียกว่า plugin) ใช้ Hot Reload หรือ Hot Restart ไม่ได้ ต้องรันแอปใหม่ทั้งหมด ถ้าไม่ทำจะเจอ `MissingPluginException`
>
> **ทำไมต้อง `--web-port 8080`:** Chrome เก็บข้อมูลแยกตามพอร์ต ถ้าไม่ระบุ Flutter จะสุ่มพอร์ตใหม่ทุกครั้งที่รัน ปิดแล้วเปิดใหม่ข้อมูลจึงดูเหมือนหาย ถ้ารันด้วย `F5` ให้ตั้งค่าในข้อ 18.3

### 18.2 โหลดและบันทึกใน `lib/pages/home_page.dart`

ต่อจากโค้ดขั้นที่ 15 ให้แก้ 5 จุด

1. เพิ่ม `import` ของแพ็กเกจ
2. เพิ่มตัวแปร `prefs` ต่อจาก state เดิม
3. เพิ่ม `initState()` และเมธอด `loadProfile()`, `saveProfile()`
4. ปุ่มถูกใจ: เรียก `saveProfile()` หลัง `setState`
5. ปุ่มดินสอ: เรียก `saveProfile()` หลังรับค่ากลับ

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน     | ก่อน (ขั้นที่ 15)                          | หลัง (ขั้นที่ 18)                                                 |
| ----------------- | ------------------------------------------ | ----------------------------------------------------------------- |
| `import`          | `material_ui` + 4 หน้า                     | เพิ่ม `package:shared_preferences/shared_preferences.dart`        |
| ตัวแปรใน State    | `likes`, `showContact`, `name`, `major`    | เพิ่ม `final prefs = SharedPreferencesAsync();`                   |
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
import 'package:shared_preferences/shared_preferences.dart'; // ← เพิ่ม
import 'edit_profile_page.dart';
```

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี';
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';
  final prefs = SharedPreferencesAsync(); // ← เพิ่ม

  // ===== ส่วนที่เพิ่มใหม่: โหลดและบันทึกข้อมูล =====
  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final savedName = await prefs.getString('name');
    final savedMajor = await prefs.getString('major');
    final savedLikes = await prefs.getInt('likes');
    if (!mounted) return; // หน้าถูกปิดไปแล้ว ไม่ต้องทำต่อ
    setState(() {
      name = savedName ?? name;
      major = savedMajor ?? major;
      likes = savedLikes ?? likes;
    });
  }

  Future<void> saveProfile() async {
    await prefs.setString('name', name);
    await prefs.setString('major', major);
    await prefs.setInt('likes', likes);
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

- **แพ็กเกจ (package)** คือโค้ดที่คนอื่นเขียนไว้ให้ใช้ ค้นหาได้ที่ [pub.dev](https://pub.dev) คำสั่ง `flutter pub add ชื่อแพ็กเกจ` จะดาวน์โหลดและเพิ่มชื่อลงใน `pubspec.yaml` ให้
- `shared_preferences` เก็บข้อมูลเป็นคู่ **"ชื่อ (key): ค่า"** เหมือน Map เช่น `'name': 'สมชาย ใจดี'` เก็บได้เฉพาะชนิดพื้นฐาน (`String`, `int`, `double`, `bool`, `List<String>`)
- คำสั่งที่ใช้: `setString('name', name)` บันทึก และ `getString('name')` อ่าน (ชนิดอื่นใช้ `setInt`/`getInt`, `setBool`/`getBool` ฯลฯ) **ชื่อ key ตอนบันทึกกับตอนอ่านต้องสะกดตรงกัน**
- การอ่าน/เขียนข้อมูลในเครื่องใช้เวลา (แม้จะสั้นมาก) คำสั่งเหล่านี้จึงคืนค่าเป็น **`Future`** แปลว่า "ค่าที่จะได้ในอนาคต" ต้องใช้ `await` เพื่อรอ และเมธอดที่มี `await` ต้องเป็น `async` (เหมือน `await Navigator.push` ในขั้นที่ 14)
- `Future<void>` คือเมธอด `async` ที่ไม่ได้คืนค่าอะไร
- `getString` คืน `null` ถ้ายังไม่เคยบันทึก (เปิดแอปครั้งแรก) จึงใช้ `savedName ?? name` คือ "ถ้าไม่มีค่าที่บันทึกไว้ ให้ใช้ค่าเริ่มต้นเดิม"
- `initState()` เป็น `async` ไม่ได้ จึงแยกงานโหลดไปไว้ในเมธอด `loadProfile()` แล้วเรียกจาก `initState()` อีกที หน้าจอจะแสดงค่าเริ่มต้นแวบหนึ่งก่อน แล้วค่อยเปลี่ยนเป็นค่าที่บันทึกไว้เมื่อโหลดเสร็จ
- `mounted` เป็น `true` ถ้าหน้านี้ยังเปิดอยู่ ระหว่างรอ `await` ผู้ใช้อาจปิดหน้าไปแล้ว ถ้าเรียก `setState` ตอนนั้นจะเกิด error จึงต้องเช็กก่อนทุกครั้งที่จะ `setState` หลัง `await`
- `saveProfile()` เรียกหลัง `setState` ได้เลยโดยไม่ต้อง `await` เพราะไม่ต้องรอให้บันทึกเสร็จก่อนทำอย่างอื่น

### 18.3 (แนะนำ) ให้ `F5` ใช้พอร์ตเดิมทุกครั้ง

ถ้ารันด้วย `F5` ให้สร้างไฟล์ `.vscode/launch.json` ในโฟลเดอร์ `myapp` (หรือเปิดแถบ **Run and Debug** แล้วกด **create a launch.json file** > **Dart & Flutter**) แล้วใส่ `args` ดังนี้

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

**ลองดู:** บน Chrome กด `F12` > แท็บ **Application** > **Local Storage** จะเห็นข้อมูลที่บันทึกไว้ (ชื่อ key ขึ้นต้นด้วย `flutter.`)

## ขั้นที่ 19: บันทึกรายการที่ต้องอ่าน

หน้ารายการที่ต้องอ่านมีข้อมูลเป็น **List** และแต่ละรายการมี 2 อย่าง คือ ชื่อเรื่อง กับ อ่านแล้วหรือยัง ขั้นนี้จะ

1. สร้าง Model `ReadingItem` เก็บ "ชื่อเรื่อง + อ่านแล้วหรือยัง" ไว้ด้วยกัน (วิธีที่ดีกว่า `List<bool>` ในแบบฝึกหัดข้อ 5 สัปดาห์ที่ 3)
2. แปลงทั้ง List เป็นข้อความ **JSON** แล้วบันทึกด้วย `shared_preferences` (เพราะ `shared_preferences` เก็บ object ของเราตรง ๆ ไม่ได้)

```text
บันทึก  List<ReadingItem> ──toJson()──▶ List<Map> ──jsonEncode──▶ String ──setString──▶ เครื่อง
โหลด    เครื่อง ──getString──▶ String ──jsonDecode──▶ List<Map> ──fromJson()──▶ List<ReadingItem>
```

### 19.1 สร้าง Model `lib/models/reading_item.dart`

**โค้ดฉบับเต็มของ** `lib/models/reading_item.dart` (ไฟล์ใหม่)

```dart
class ReadingItem {
  ReadingItem({required this.title, this.done = false});

  final String title; // ชื่อเรื่อง
  bool done; // อ่านแล้วหรือยัง (เปลี่ยนได้ จึงไม่มี final)

  // แปลง object เป็น Map เพื่อเตรียมบันทึก
  Map<String, dynamic> toJson() {
    return {'title': title, 'done': done};
  }

  // สร้าง object จาก Map ที่อ่านกลับมา
  factory ReadingItem.fromJson(Map<String, dynamic> json) {
    return ReadingItem(
      title: json['title'] as String,
      done: json['done'] as bool,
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
| แปลงเพื่อบันทึก        | ไม่มี (ข้อมูลอยู่ในโค้ด)       | `toJson()` และ `ReadingItem.fromJson(...)`         |

**อธิบาย**

- `this.done = false` คือ field ที่มีค่าเริ่มต้น สร้างด้วย `ReadingItem(title: 'อ่านบทที่ 1')` ได้เลย `done` จะเป็น `false` ให้เอง
- **JSON** คือรูปแบบข้อความมาตรฐานสำหรับเก็บและส่งข้อมูล หน้าตาเหมือน Map ของ Dart เช่น `{"title":"อ่านบทที่ 1","done":false}`
- `Map<String, dynamic>` คือ Map ที่ key เป็น `String` ส่วนค่าเป็นชนิดอะไรก็ได้ (`dynamic`) เพราะ `title` เป็น `String` แต่ `done` เป็น `bool`
- `toJson()` แปลง object เป็น Map เพื่อส่งให้ `jsonEncode` แปลงต่อเป็นข้อความ
- `factory ReadingItem.fromJson(...)` คือ **constructor อีกแบบ** ที่สร้าง `ReadingItem` จาก Map เรียกใช้ด้วย `ReadingItem.fromJson(map)` คำว่า `factory` แปลว่า constructor นี้สร้าง object ด้วยการ `return` เอง
- `json['title'] as String` บอก Dart ว่า "ค่านี้เป็น `String` แน่นอน" เพราะค่าที่อ่านจาก Map เป็น `dynamic`

### 19.2 เขียน `lib/pages/reading_list_page.dart` ใหม่

**โค้ดฉบับเต็มของ** `lib/pages/reading_list_page.dart`

```dart
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reading_item.dart';

class ReadingListPage extends StatefulWidget {
  const ReadingListPage({super.key});

  @override
  State<ReadingListPage> createState() => _ReadingListPageState();
}

class _ReadingListPageState extends State<ReadingListPage> {
  final List<ReadingItem> items = []; // ← เปลี่ยน: เริ่มจาก List ว่าง แล้วโหลดทีหลัง
  final inputController = TextEditingController();
  final prefs = SharedPreferencesAsync();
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

  // ===== ส่วนที่เพิ่มใหม่: โหลดและบันทึก =====
  Future<void> loadItems() async {
    final saved = await prefs.getString('reading_items');
    if (!mounted) return;
    setState(() {
      if (saved == null) {
        // เปิดครั้งแรก ยังไม่เคยบันทึก ใช้รายการตัวอย่าง
        items.add(ReadingItem(title: 'ทบทวน Widget tree'));
        items.add(ReadingItem(title: 'อ่านเรื่อง setState'));
      } else {
        final List<dynamic> data = jsonDecode(saved);
        for (final entry in data) {
          items.add(ReadingItem.fromJson(entry));
        }
      }
      loading = false;
    });
  }

  Future<void> saveItems() async {
    final data = items.map((item) => item.toJson()).toList();
    await prefs.setString('reading_items', jsonEncode(data));
  }
  // ==========================

  void addItem() {
    final text = inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      items.add(ReadingItem(title: text)); // ← เปลี่ยน: เพิ่มเป็น ReadingItem
    });
    inputController.clear();
    saveItems(); // ← เพิ่ม
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
    saveItems(); // ← เพิ่ม
  }

  // ===== ส่วนที่เพิ่มใหม่: สลับอ่านแล้ว/ยังไม่อ่าน =====
  void toggleDone(int index) {
    setState(() {
      items[index].done = !items[index].done;
    });
    saveItems();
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
| `import`               | `material_ui` บรรทัดเดียว                         | เพิ่ม `dart:convert`, `shared_preferences`, `reading_item.dart`  |
| ชนิดของ List           | `List<String>` มีข้อมูลตัวอย่างในโค้ด             | `List<ReadingItem>` เริ่มว่าง แล้วโหลดใน `initState()`           |
| ตัวแปรใหม่             | —                                                 | `prefs` และ `bool loading`                                       |
| เมธอดใหม่              | —                                                 | `loadItems()`, `saveItems()`, `toggleDone()`                     |
| เพิ่ม/ลบรายการ         | `setState` อย่างเดียว                             | `setState` แล้ว `saveItems()`                                    |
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
    setState(() {
      items.add(text);
    });
    inputController.clear();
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
  final prefs = SharedPreferencesAsync(); // ← เพิ่ม
  bool loading = true; // ← เพิ่ม
```

```dart
    setState(() {
      items.add(ReadingItem(title: text)); // ← เปลี่ยน
    });
    inputController.clear();
    saveItems(); // ← เพิ่ม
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

- `import 'dart:convert';` นำเข้า `jsonEncode` และ `jsonDecode` ซึ่งเป็นของ Dart เอง (ไม่ต้อง `pub add`) นิยมเขียน `import 'dart:...'` ไว้บนสุดแล้วเว้น 1 บรรทัด
- `jsonEncode(data)` แปลง List/Map เป็นข้อความ JSON ส่วน `jsonDecode(saved)` แปลงข้อความ JSON กลับเป็น List/Map
- `items.map((item) => item.toJson()).toList()` คือ "เอาทุก `item` ใน `items` ไปแปลงด้วย `toJson()` แล้วรวมเป็น List ใหม่"
- `for (final entry in data) { ... }` วนทีละรายการใน `data` แล้วสร้าง `ReadingItem` เพิ่มเข้า `items`
- `items.where((item) => item.done)` คัดเฉพาะรายการที่ `done` เป็น `true` แล้ว `.length` นับจำนวน
- `items[index].done = !items[index].done;` แก้ field ใน object ได้โดยตรง เพราะ `done` ไม่มี `final`
- ทุกครั้งที่ข้อมูลเปลี่ยน (เพิ่ม ลบ สลับ) ต้องเรียก `saveItems()` บันทึกทั้ง List ใหม่
- `Checkbox` คือช่องติ๊ก `value` บอกว่าติ๊กอยู่หรือไม่ `onChanged` ทำงานเมื่อกด
- `CircularProgressIndicator` คือวงกลมหมุนบอกว่า "กำลังโหลด" ใช้ `loading ? A : B` เลือกว่าจะแสดงวงกลมหรือเนื้อหา
- `final item = items[index];` ใช้แบบเดียวกับขั้นที่ 16

**ลองดู:** เพิ่มรายการ 2–3 อย่าง ติ๊กอ่านแล้ว 1 อย่าง แล้วกด `R` ทุกอย่างยังอยู่ครบ (สัปดาห์ที่ 3 หายหมด)

**ลองดู:** ใน Chrome `F12` > **Application** > **Local Storage** ดูค่าของ `flutter.reading_items` จะเห็นข้อความ JSON เช่น `[{"title":"ทบทวน Widget tree","done":true}, ...]`

## ขั้นที่ 20: เพื่อนร่วมชั้นจากอินเทอร์เน็ต (มินิโปรเจกต์สัปดาห์ที่ 4)

รวมทุกอย่างที่เรียนในสัปดาห์นี้: Model + `fromJson` + `async`/`await` + `jsonDecode` สร้างหน้า "เพื่อนร่วมชั้น" ที่ **ดึงรายชื่อจากอินเทอร์เน็ต** โดยใช้ข้อมูลทดลองจาก [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) (เว็บที่ให้ข้อมูลปลอมไว้ฝึกเขียนโปรแกรม รายชื่อเป็นภาษาอังกฤษ)

ลองเปิด <https://jsonplaceholder.typicode.com/users> ในเบราว์เซอร์ก่อน จะเห็นข้อมูล JSON แบบนี้ (ย่อไว้)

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
- Model นี้มีแค่ `fromJson` ไม่มี `toJson` เพราะเราแค่อ่านข้อมูลจากเน็ต ไม่ได้บันทึก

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
| ข้อมูลมาจาก        | ในเครื่อง (`prefs.getString`)                | อินเทอร์เน็ต (`http.get`)                                |
| แปลงข้อความเป็น List | `jsonDecode(saved)`                          | `jsonDecode(response.body)`                              |
| สร้าง object       | `ReadingItem.fromJson(entry)`                | `Friend.fromJson(entry)`                                 |
| ระหว่างโหลด        | ตัวแปร `bool loading` + `setState` เอง       | `FutureBuilder` จัดการให้ (`ConnectionState.waiting`)    |
| ตอนเกิดข้อผิดพลาด  | ไม่มี (อ่านในเครื่องแทบไม่พลาด)              | แสดงไอคอน ข้อความ และปุ่ม "ลองใหม่"                      |
| แก้ไขข้อมูล        | เพิ่ม/ลบ/ติ๊กได้                             | อ่านอย่างเดียว                                           |

**อธิบาย**

- `import 'package:http/http.dart' as http;` ตั้งชื่อเล่นให้แพ็กเกจว่า `http` เวลาเรียกต้องขึ้นต้นด้วย `http.` เช่น `http.get(...)` ทำให้รู้ชัดว่าคำสั่งนี้มาจากแพ็กเกจไหน
- `Uri.parse('https://...')` แปลงข้อความเป็นที่อยู่เว็บ (URL) ที่ `http.get` ใช้ได้
- `await http.get(url)` ส่งคำขอไปที่เว็บแล้วรอผลตอบกลับ (`response`)
  - `response.statusCode` คือรหัสผลลัพธ์ `200` = สำเร็จ, `404` = ไม่พบ, `500` = เซิร์ฟเวอร์มีปัญหา
  - `response.body` คือเนื้อหาที่ได้ (ข้อความ JSON)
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
import 'package:shared_preferences/shared_preferences.dart';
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
  final prefs = SharedPreferencesAsync();

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final savedName = await prefs.getString('name');
    final savedMajor = await prefs.getString('major');
    final savedLikes = await prefs.getInt('likes');
    if (!mounted) return;
    setState(() {
      name = savedName ?? name;
      major = savedMajor ?? major;
      likes = savedLikes ?? likes;
    });
  }

  Future<void> saveProfile() async {
    await prefs.setString('name', name);
    await prefs.setString('major', major);
    await prefs.setInt('likes', likes);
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
| `import`          | `material_ui`, `shared_preferences` + 4 หน้า        | เพิ่ม `import 'friends_page.dart';`  |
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
│   ├── models/                      ← ใหม่: class เก็บข้อมูล
│   │   ├── subject.dart             ← วิชา (รหัส ชื่อ หน่วยกิต)
│   │   ├── reading_item.dart        ← เรื่องที่ต้องอ่าน (ชื่อ อ่านแล้วหรือยัง) + toJson/fromJson
│   │   └── friend.dart              ← เพื่อน (ชื่อ อีเมล โทรศัพท์ เมือง) + fromJson
│   └── pages/
│       ├── home_page.dart           ← โปรไฟล์ บันทึกถาวร + ปุ่ม 4 ปุ่ม
│       ├── edit_profile_page.dart   ← ฟอร์มแก้ไข ตรวจข้อมูลก่อนบันทึก
│       ├── image_page.dart          ← รูปที่ชอบ 3 รูป (ไม่ได้แก้)
│       ├── list_page.dart           ← รายการวิชา (List<Subject>)
│       ├── subject_detail_page.dart ← รายละเอียดวิชา (รับ Subject)
│       ├── reading_list_page.dart   ← รายการที่ต้องอ่าน บันทึกถาวร ติ๊กอ่านแล้วได้
│       └── friends_page.dart        ← เพื่อนร่วมชั้นจากอินเทอร์เน็ต (ใหม่)
└── pubspec.yaml                     ← เพิ่ม shared_preferences และ http
```

```text
HomePage ──push(name, major)──▶ EditProfilePage ──pop({name, major})──▶ HomePage ──▶ บันทึกลงเครื่อง
HomePage ──push──▶ ImagePage
HomePage ──push──▶ ListPage ──push(Subject)──▶ SubjectDetailPage
HomePage ──push──▶ ReadingListPage ◀──โหลด/บันทึก──▶ เครื่อง (shared_preferences)
HomePage ──push──▶ FriendsPage ◀──http.get── jsonplaceholder.typicode.com
```

**เปรียบเทียบ ภาพรวม ต้นสัปดาห์ - ท้ายสัปดาห์**

| หัวข้อ                | ต้นสัปดาห์ (ขั้นที่ 15)              | ท้ายสัปดาห์ (ขั้นที่ 20)                                    |
| --------------------- | ------------------------------------ | ----------------------------------------------------------- |
| จำนวนไฟล์ใน `lib/`    | 7                                    | 11 (เพิ่ม `models/` 3 ไฟล์ และ `friends_page.dart`)         |
| จำนวนหน้า             | 6                                    | 7                                                           |
| แพ็กเกจที่ติดตั้งเพิ่ม | ไม่มี                                | `shared_preferences`, `http`                                |
| รูปแบบข้อมูล          | `String` แยกกัน, `List<String>`      | Model: `Subject`, `ReadingItem`, `Friend`                   |
| ตรวจข้อมูลที่พิมพ์    | ไม่มี                                | `Form` + `validator`                                        |
| กด `R` / ปิดแอป       | ข้อมูลที่แก้และเพิ่มหายหมด           | โปรไฟล์และรายการที่ต้องอ่านยังอยู่                          |
| ข้อมูลจากอินเทอร์เน็ต | มีแค่รูป (`NetworkImage`)            | ดึงข้อมูล JSON ด้วย `http.get` + `FutureBuilder`            |

## ปัญหาที่เจอบ่อย

| อาการ                                                                  | สาเหตุ                                                         | วิธีแก้                                                                         |
| ---------------------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `Target of URI doesn't exist: 'package:shared_preferences/...'`        | ยังไม่ได้ติดตั้งแพ็กเกจ                                        | รัน `flutter pub add shared_preferences` (หรือ `http`) ในโฟลเดอร์ `myapp`       |
| `MissingPluginException`                                               | ติดตั้งแพ็กเกจแล้วใช้ Hot Reload/Hot Restart                   | หยุดแอปแล้วรันใหม่ทั้งหมด                                                       |
| `Target of URI doesn't exist: '../models/subject.dart'`                | เส้นทางผิด หรือสร้างโฟลเดอร์ `models` ไว้นอก `lib`             | ตรวจว่าไฟล์อยู่ที่ `lib/models/subject.dart`                                    |
| กดบันทึกแล้วไม่มีข้อความสีแดงทั้งที่ช่องว่าง                           | ใช้ `TextField` แทน `TextFormField` หรือไม่ได้ครอบด้วย `Form`  | เปลี่ยนเป็น `TextFormField` และครอบ `Column` ด้วย `Form(key: formKey, ...)`     |
| `Null check operator used on a null value` ตอนกดบันทึก                 | ลืมใส่ `key: formKey` ให้ `Form`                               | เพิ่ม `key: formKey,` ใน `Form`                                                 |
| ปิดแอปแล้วรันใหม่ ข้อมูลหาย (Chrome)                                   | Flutter สุ่มพอร์ตใหม่ Chrome จึงมองเป็นคนละเว็บ                | รันด้วย `--web-port 8080` (ขั้นที่ 18.3)                                        |
| `setState() called after dispose()`                                    | เรียก `setState` หลัง `await` ตอนหน้าถูกปิดไปแล้ว              | เพิ่ม `if (!mounted) return;` ก่อน `setState`                                   |
| `type 'Null' is not a subtype of type 'String'`                        | ชื่อ key ใน `fromJson` สะกดไม่ตรงกับข้อมูลจริง                 | เปิด URL ในเบราว์เซอร์ แล้วตรวจชื่อ key (ตัวพิมพ์เล็ก/ใหญ่ต้องตรงกัน)           |
| `ClientException: Failed to fetch` หรือ `SocketException`              | ไม่มีอินเทอร์เน็ต หรือ URL ผิด                                 | ตรวจเน็ต และลองเปิด URL ในเบราว์เซอร์                                           |
| หน้าเพื่อนร่วมชั้นโหลดใหม่ตลอด วงกลมหมุนไม่หยุด                         | เขียน `future: fetchFriends()` ไว้ใน `build()`                 | สร้าง Future ใน `initState()` เก็บไว้ในตัวแปร แล้วใช้ `future: futureFriends`   |
| แอป macOS โหลดข้อมูลจากเน็ตไม่ได้ (Chrome ได้)                         | macOS ต้องขออนุญาตใช้เน็ตก่อน                                  | เพิ่ม `com.apple.security.network.client` เป็น `true` ใน `macos/Runner/*.entitlements` |

## แบบฝึกหัดสัปดาห์ที่ 4

ทุกข้อให้แก้ต่อจากโค้ดฉบับสมบูรณ์ของขั้นที่ 20 (ลองทำเองก่อน แล้วค่อยดู[เฉลย](#เฉลยแบบฝึกหัดสัปดาห์ที่-4))

- [ ] **หน่วยกิตรวม:** ใน `list_page.dart` แสดงหน่วยกิตรวมของทุกวิชาบน `AppBar` เช่น "วิชาที่เรียน (17 หน่วยกิต)" คำใบ้: ใช้ `for` วนบวก `subject.credits`
- [ ] **ต้องมีนามสกุล:** ใน `edit_profile_page.dart` เพิ่มเงื่อนไขใน `validator` ของช่องชื่อ ถ้าไม่มีเว้นวรรค (มีแค่ชื่อ ไม่มีนามสกุล) ให้แสดง "กรุณากรอกทั้งชื่อและนามสกุล" คำใบ้: `value.contains(' ')`
- [ ] **คืนค่าเริ่มต้น:** ใน `home_page.dart` เพิ่มปุ่มบน `AppBar` (ต่อจากปุ่มดินสอ) กดแล้วลบข้อมูลโปรไฟล์ที่บันทึกไว้ และกลับเป็นชื่อ ชั้นปี และจำนวนถูกใจเริ่มต้น คำใบ้: `prefs.remove('name')`
- [ ] **หน้ารายละเอียดเพื่อน:** สร้าง `friend_detail_page.dart` (โครงเหมือน `subject_detail_page.dart`) รับ `Friend` แล้วแสดงชื่อ อีเมล โทรศัพท์ และเมือง จากนั้นทำให้แตะที่เพื่อนใน `friends_page.dart` แล้วเปิดหน้านี้
- [ ] **ท้าทาย:** ใน `friends_page.dart` เพิ่มช่องค้นหาด้านบน พิมพ์แล้วแสดงเฉพาะเพื่อนที่ชื่อมีคำที่พิมพ์ (ไม่สนตัวพิมพ์เล็ก/ใหญ่) โดย **ไม่โหลดจากเน็ตใหม่** ทุกครั้งที่พิมพ์ คำใบ้: เก็บคำค้นใน state แล้วใช้ `where` กับ `toLowerCase()`

**คำถามทบทวน**

1. ทำไมการเก็บวิชาเป็น `List<Subject>` ดีกว่าเก็บ `List<String>` แยก 3 ตัว (ชื่อ รหัส หน่วยกิต)
2. `validator` คืนค่าอะไรเมื่อข้อมูลผ่าน และอะไรเมื่อไม่ผ่าน
3. ทำไมต้องหยุดแอปแล้วรันใหม่หลัง `flutter pub add shared_preferences`
4. `shared_preferences` เก็บ `List<ReadingItem>` ตรง ๆ ไม่ได้ เราแก้ปัญหานี้อย่างไร
5. `Future`, `async` และ `await` คืออะไร และทำไมการอ่านข้อมูลในเครื่องหรือจากเน็ตต้องใช้
6. ทำไมต้องสร้าง Future ใน `initState()` แทนการเขียน `future: fetchFriends()` ใน `build()`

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
              await prefs.remove('name');
              await prefs.remove('major');
              await prefs.remove('likes');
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

- `prefs.remove('name')` ลบข้อมูลของ key นั้นออกจากเครื่อง ครั้งหน้าที่เปิดแอป `getString('name')` จะได้ `null` และใช้ค่าเริ่มต้น
- ไม่ใช้ `prefs.clear()` เพราะจะลบรายการที่ต้องอ่าน (`reading_items`) ไปด้วย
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
3. `shared_preferences` เป็น plugin ที่มีโค้ดฝั่งระบบ (Android, iOS, เว็บ ฯลฯ) ซึ่งต้องคอมไพล์ใส่แอปตอนเริ่มรัน Hot Reload/Hot Restart อัปเดตแค่โค้ด Dart จึงไม่มีโค้ดส่วนนั้นและเกิด `MissingPluginException`
4. แปลงเป็นข้อความก่อน: แต่ละ object แปลงเป็น Map ด้วย `toJson()` แล้วแปลงทั้ง List เป็นข้อความ JSON ด้วย `jsonEncode` จึงบันทึกด้วย `setString` ได้ ตอนโหลดทำย้อนกลับ: `getString` → `jsonDecode` → `ReadingItem.fromJson`
5. `Future` คือค่าที่จะได้ในอนาคต `await` คือรอให้ได้ค่านั้นก่อนแล้วค่อยทำบรรทัดถัดไป และฟังก์ชันที่ใช้ `await` ต้องเป็น `async` การอ่านข้อมูลในเครื่องหรือจากเน็ตใช้เวลา ถ้าให้แอปหยุดรอเฉย ๆ หน้าจอจะค้าง การใช้ `Future` ทำให้แอปยังตอบสนองได้ระหว่างรอ
6. `build()` ถูกเรียกใหม่ทุกครั้งที่หน้าจอต้องวาดใหม่ (เช่น `setState`, หมุนจอ) ถ้าสร้าง Future ใน `build()` จะส่งคำขอไปเว็บใหม่ทุกครั้ง เปลืองเน็ตและวงกลมหมุนไม่หยุด `initState()` ทำงานครั้งเดียวตอนเปิดหน้า จึงโหลดครั้งเดียว และจะโหลดใหม่เฉพาะตอนที่เราสั่ง (`reload()`)

## สรุป 4 สัปดาห์

| สัปดาห์ | สิ่งที่ทำได้                                                                |
| ------- | --------------------------------------------------------------------------- |
| 1       | สร้างหน้าจอด้วย Widget: `Scaffold`, `Text`, `Column`                        |
| 2       | จัดวาง ใส่รูป แยกไฟล์ และเปลี่ยนหน้าด้วย `Navigator`                        |
| 3       | ทำให้หน้าจอตอบสนองด้วย `StatefulWidget` + `setState` และส่งข้อมูลระหว่างหน้า |
| 4       | จัดข้อมูลเป็น Model ตรวจฟอร์ม บันทึกข้อมูลถาวร และดึงข้อมูลจากอินเทอร์เน็ต  |

ตอนนี้แอปโปรไฟล์ของเรามีครบทุกส่วนพื้นฐานของแอปจริงแล้ว ขั้นต่อไปที่น่าศึกษา เช่น เมนูด้านล่าง (`NavigationBar`) ธีมและโหมดมืด การแชร์ข้อมูลระหว่างหลายหน้าด้วย state management (เช่น `provider`) และการเก็บข้อมูลบนฐานข้อมูลออนไลน์
