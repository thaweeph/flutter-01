# สัปดาห์ที่ 3: ปฏิสัมพันธ์และ State

**เป้าหมาย:** ต่อยอดแอป 3 หน้าจาก[สัปดาห์ที่ 2](week02.md) ให้ **ตอบสนองเมื่อกด รับข้อความที่พิมพ์ และส่งข้อมูลระหว่างหน้าได้** ปิดท้ายด้วยมินิโปรเจกต์หน้า "รายการที่ต้องอ่าน" ที่เพิ่มและลบรายการได้เอง

| ขั้น | หัวข้อ                           | สิ่งที่ได้เรียน                                                           |
| ---- | -------------------------------- | ------------------------------------------------------------------------- |
| 11   | State แรกของเรา                  | `StatefulWidget`, `State`, `setState()`                                   |
| 12   | แสดง/ซ่อนเนื้อหา                 | `bool`, `if` ใน `children`, `IconButton`, `? :`                           |
| 13   | รับข้อความจากผู้ใช้              | `TextField`, `TextEditingController`, `dispose()`, `AppBar.actions`       |
| 14   | ส่งข้อมูลระหว่างหน้า             | constructor รับค่า, `initState()`, `Navigator.pop(context, ค่า)`, `await` |
| 15   | รายการที่ต้องอ่าน (มินิโปรเจกต์) | `List.add`, `List.removeAt`, `Expanded` + `ListView`                      |

**เริ่มต้น:** เปิดโปรเจกต์ `myapp` เดิม ใช้โค้ดจาก[ขั้นที่ 10 ของสัปดาห์ที่ 2](week02.md#ขั้นที่-10-หน้ารายการข้อมูล) ซึ่งมี 4 ไฟล์ คือ `main.dart`, `pages/home_page.dart`, `pages/image_page.dart` และ `pages/list_page.dart` (สัปดาห์นี้ **ไม่ต้องแก้** `main.dart`)

## ขั้นที่ 11: State แรกของเรา ด้วย StatefulWidget

ที่ผ่านมาทุกหน้าเป็น `StatelessWidget` คือหน้าตาคงที่ ถ้าต้องการให้หน้าจอ **เปลี่ยนเมื่อผู้ใช้กด** ต้องใช้ `StatefulWidget` ซึ่งเก็บข้อมูลที่เปลี่ยนได้ (เรียกว่า **state**) ไว้

ขั้นนี้จะเพิ่มปุ่ม "ถูกใจ" ใต้ชั้นปีในหน้าโปรไฟล์ กดแล้วตัวเลขเพิ่มขึ้นทีละ 1

**วิธีเปลี่ยนเป็น StatefulWidget แบบง่าย:** ใน `lib/pages/home_page.dart` คลิกที่คำว่า `StatelessWidget` กด `Ctrl + .` แล้วเลือก **Convert to StatefulWidget** VS Code จะสร้างโครงให้ทั้งหมด

**โค้ดฉบับเต็มของ `lib/pages/home_page.dart`**

```dart
import 'package:material_ui/material_ui.dart';
import 'image_page.dart';
import 'list_page.dart';

// ===== เปลี่ยน StatelessWidget เป็น StatefulWidget =====
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int likes = 0; // state: จำนวนคนกดถูกใจ
  // ==========================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('โปรไฟล์ของฉัน'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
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
            const Text(
              'สมชาย ใจดี',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            // ===== ส่วนที่เพิ่มใหม่: ปุ่มถูกใจ =====
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
              },
              icon: const Icon(Icons.favorite, color: Colors.red),
              label: Text('ถูกใจ $likes'),
            ),
            // ==========================
            const SizedBox(height: 24),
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
          ],
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน       | ก่อน (ขั้นที่ 10)                          | หลัง (ขั้นที่ 11)                                         |
| ------------------- | ------------------------------------------ | --------------------------------------------------------- |
| ชนิดของ Widget      | `class HomePage extends StatelessWidget`   | `class HomePage extends StatefulWidget`                   |
| จำนวน class         | 1 (`HomePage`)                             | 2 (`HomePage` + `_HomePageState`)                         |
| `build()` อยู่ที่   | `HomePage`                                 | ย้ายไปอยู่ใน `_HomePageState`                             |
| ข้อมูลที่เปลี่ยนได้ | ไม่มี                                      | `int likes = 0;`                                          |
| ปุ่มถูกใจ           | ไม่มี                                      | `OutlinedButton.icon` ใต้ชั้นปี กดแล้วเรียก `setState()`  |
| ข้อความบนปุ่ม       | —                                          | `Text('ถูกใจ $likes')` (ไม่มี `const` เพราะค่าเปลี่ยนได้) |
| ส่วนอื่นทั้งหมด     | รูป ชื่อ กล่องติดต่อ งานอดิเรก ปุ่ม 2 ปุ่ม | เหมือนเดิม                                                |

ก่อน

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ...
            const Text(
              'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
```

หลัง

```dart
class HomePage extends StatefulWidget { // ← เปลี่ยน
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState(); // ← เพิ่ม
}

class _HomePageState extends State<HomePage> { // ← เพิ่ม class ที่ 2
  int likes = 0; // ← เพิ่ม state

  @override
  Widget build(BuildContext context) { // ← build() ย้ายมาอยู่ที่นี่
    return Scaffold(
      ...
            const Text(
              'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์',
              style: TextStyle(fontSize: 16, color: Colors.grey),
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
```

> `...` คือส่วนที่ย่อไว้ให้อ่านง่าย โค้ดจริงดูได้จากโค้ดฉบับเต็มด้านบน

**อธิบาย**

- `StatefulWidget` แบ่งเป็น 2 class: `HomePage` (ตัว Widget ที่ไม่เปลี่ยน) และ `_HomePageState` (เก็บ state และมี `build()`)
- `createState()` บอก Flutter ว่า state ของ `HomePage` คือ `_HomePageState`
- ชื่อที่ขึ้นต้นด้วย `_` คือ **private** ใช้ได้เฉพาะในไฟล์นี้
- `likes++` คือเพิ่มค่าขึ้น 1 (เหมือน `likes = likes + 1`)
- `setState(() { ... })` บอก Flutter ว่า "state เปลี่ยนแล้ว ช่วยเรียก `build()` ใหม่" หน้าจอจึงแสดงตัวเลขใหม่
- `'ถูกใจ $likes'` แทรกค่าตัวแปรในข้อความด้วย `$ชื่อตัวแปร` (ถ้าเป็นนิพจน์ให้ใช้ `${...}` เช่น `'${index + 1}'`)
- `OutlinedButton` คือปุ่มแบบมีเส้นขอบ (ต่างจาก `ElevatedButton` ที่มีพื้นหลัง)

**ลองดู (สำคัญ):** ลบ `setState(() { ... })` ออกให้เหลือแค่ `likes++;` แล้วกดปุ่ม จะเห็นว่าตัวเลข **ไม่เปลี่ยน** ทั้งที่ค่า `likes` เพิ่มจริง เพราะไม่มีใครบอก Flutter ให้วาดหน้าจอใหม่ (ลองเสร็จแล้วให้ใส่ `setState` กลับคืน)

**ลองดู:** กด Hot Reload (`r`) ตัวเลขยังอยู่ แต่กด Hot Restart (`R`) ตัวเลขกลับเป็น 0 เพราะ Hot Restart สร้าง state ใหม่ทั้งหมด (ตรงกับตารางคีย์ลัดใน [README](readme.md))

## ขั้นที่ 12: แสดง/ซ่อนข้อมูลติดต่อ

ใช้ state ชนิด `bool` (`true`/`false`) จำว่าตอนนี้กล่องข้อมูลติดต่อ "แสดงอยู่" หรือไม่ แล้วเพิ่มหัวข้อ "ข้อมูลติดต่อ" ที่มีปุ่มลูกศรไว้กดสลับ

ต่อจากโค้ดขั้นที่ 11 ให้แก้ `lib/pages/home_page.dart` 2 จุด

1. เพิ่มตัวแปร `showContact` ต่อจาก `likes`
2. เพิ่มแถวหัวข้อ "ข้อมูลติดต่อ" และใส่ `if (showContact)` หน้า `Container` กล่องข้อมูลติดต่อ

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน          | ก่อน (ขั้นที่ 11) | หลัง (ขั้นที่ 12)                                                       |
| ---------------------- | ----------------- | ----------------------------------------------------------------------- |
| state                  | `int likes = 0;`  | เพิ่ม `bool showContact = true;`                                        |
| หัวข้อเหนือกล่องติดต่อ | ไม่มี             | `Row` มีข้อความ "ข้อมูลติดต่อ" + `Spacer` + `IconButton` ลูกศร          |
| กล่องข้อมูลติดต่อ      | แสดงตลอด          | แสดงเฉพาะเมื่อ `showContact` เป็น `true` (`if (showContact)`)           |
| ไอคอนลูกศร             | —                 | `showContact ? Icons.expand_less : Icons.expand_more` (ขึ้น/ลงตามสถานะ) |

ก่อน

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
```

```dart
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(...),
              child: const Column(children: [Row(...), Row(...), Row(...)]),
            ),
            const SizedBox(height: 24),
            const Text(
              'งานอดิเรก',
```

หลัง

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true; // ← เพิ่ม
```

```dart
            const SizedBox(height: 24),
            // ===== ส่วนที่เพิ่มใหม่: หัวข้อพร้อมปุ่มแสดง/ซ่อน =====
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
            // ==========================
            if (showContact) // ← เพิ่ม: แสดงกล่องเฉพาะตอน showContact เป็น true
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(...),
                child: const Column(children: [Row(...), Row(...), Row(...)]),
              ),
            const SizedBox(height: 24),
            const Text(
              'งานอดิเรก',
```

> หลังเพิ่ม `if (showContact)` ให้กด `Shift + Alt + F` VS Code จะเยื้อง `Container` เข้าไปให้เอง

**อธิบาย**

- `bool` เก็บค่าได้แค่ `true` (จริง) หรือ `false` (เท็จ)
- `!showContact` คือ "กลับค่า" ถ้าเดิมเป็น `true` จะได้ `false` และกลับกัน
- `if (showContact) Container(...)` ใช้ใน `children` ได้เลย ถ้าเงื่อนไขเป็น `false` Widget นั้นจะไม่ถูกใส่ลงใน `Column`
- `เงื่อนไข ? ค่าA : ค่าB` คือถ้าเงื่อนไขจริงได้ `ค่าA` ไม่จริงได้ `ค่าB` ใช้เลือกไอคอนลูกศรขึ้นหรือลง
- `Spacer()` ดันปุ่มลูกศรไปชิดขวาสุดของ `Row`
- `IconButton` คือปุ่มที่มีแต่ไอคอน ไม่มีข้อความ

**ลองดู:** เปลี่ยน `bool showContact = true;` เป็น `false` แล้วกด `R` (Hot Restart) เปิดแอปมาครั้งแรกกล่องจะถูกซ่อนไว้ก่อน

## ขั้นที่ 13: รับข้อความจากผู้ใช้ด้วย TextField

สร้างหน้า "แก้ไขโปรไฟล์" ที่มีช่องให้พิมพ์ชื่อและชั้นปี/สาขา แล้วเพิ่มปุ่มรูปดินสอบน `AppBar` ของหน้าโปรไฟล์เพื่อเปิดหน้านี้

```text
lib/
├── main.dart
└── pages/
    ├── edit_profile_page.dart   ← ไฟล์ใหม่
    ├── home_page.dart
    ├── image_page.dart
    └── list_page.dart
```

### 13.1 สร้างหน้าใหม่ `lib/pages/edit_profile_page.dart`

**โค้ดฉบับเต็มของ** `lib/pages/edit_profile_page.dart` (ไฟล์ใหม่)

```dart
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final nameController = TextEditingController();
  final majorController = TextEditingController();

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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('ชื่อที่พิมพ์: ${nameController.text}')),
                  );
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
```

**เปรียบเทียบ ก่อน - หลัง (เทียบกับ** `image_page.dart`**)**

| จุดที่เปลี่ยน  | `image_page.dart` (ขั้นที่ 9)     | `edit_profile_page.dart` (ขั้นที่ 13)                     |
| -------------- | --------------------------------- | --------------------------------------------------------- |
| ชนิดของ Widget | `StatelessWidget` (1 class)       | `StatefulWidget` (2 class) เหมือน `HomePage` ขั้นที่ 11   |
| ตัวแปรใน class | ไม่มี                             | `TextEditingController` 2 ตัว (ชื่อ, ชั้นปี/สาขา)         |
| เมธอดเพิ่มเติม | ไม่มี                             | `dispose()` คืนหน่วยความจำของ controller                  |
| เนื้อหา        | รูป 3 รูป                         | `TextField` 2 ช่อง                                        |
| ปุ่ม           | กลับหน้าโปรไฟล์ (`Navigator.pop`) | บันทึก (ตอนนี้แค่แสดง `SnackBar` ขั้นที่ 14 จะส่งค่ากลับ) |

**อธิบาย**

- `TextField` คือช่องให้ผู้ใช้พิมพ์ข้อความ
- `TextEditingController` คือตัวควบคุมช่องพิมพ์ อ่านข้อความที่พิมพ์ได้จาก `nameController.text`
- `InputDecoration` ตกแต่งช่องพิมพ์: `labelText` (ป้ายชื่อ), `prefixIcon` (ไอคอนด้านหน้า), `border` (เส้นกรอบ)
- `dispose()` ทำงานตอนหน้านี้ถูกปิด ต้องเรียก `.dispose()` ของ controller ทุกตัวที่สร้างเอง และเรียก `super.dispose()` ไว้บรรทัดสุดท้าย
- หน้านี้ต้องเป็น `StatefulWidget` เพราะ controller ต้องอยู่ตลอดตั้งแต่เปิดจนปิดหน้า

### 13.2 เพิ่มปุ่มแก้ไขบน AppBar ใน `lib/pages/home_page.dart`

ต่อจากโค้ดขั้นที่ 12 ให้แก้ 2 จุด

1. เพิ่ม `import 'edit_profile_page.dart';`
2. เพิ่ม `actions:` ใน `AppBar`

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน    | ก่อน (ขั้นที่ 12)                        | หลัง (ขั้นที่ 13)                        |
| ---------------- | ---------------------------------------- | ---------------------------------------- |
| `import`         | `material_ui`, `image_page`, `list_page` | เพิ่ม `import 'edit_profile_page.dart';` |
| `AppBar`         | มีแค่ชื่อหน้า                            | เพิ่มปุ่มรูปดินสอทางขวา (`actions:`)     |
| เมื่อกดปุ่มดินสอ | —                                        | `Navigator.push` เปิด `EditProfilePage`  |

ก่อน

```dart
import 'package:material_ui/material_ui.dart';
import 'image_page.dart';
import 'list_page.dart';
```

```dart
      appBar: AppBar(
        title: const Text('โปรไฟล์ของฉัน'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
```

หลัง

```dart
import 'package:material_ui/material_ui.dart';
import 'edit_profile_page.dart'; // ← เพิ่ม
import 'image_page.dart';
import 'list_page.dart';
```

```dart
      appBar: AppBar(
        title: const Text('โปรไฟล์ของฉัน'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        // ===== ส่วนที่เพิ่มใหม่: ปุ่มแก้ไขโปรไฟล์ =====
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'แก้ไขโปรไฟล์',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfilePage(),
                ),
              );
            },
          ),
        ],
        // ==========================
      ),
```

**อธิบาย**

- `actions:` ของ `AppBar` รับ List ของปุ่มที่จะแสดงทางขวาของแถบด้านบน
- `tooltip` คือข้อความที่โผล่เมื่อเอาเมาส์ไปวางบนปุ่ม (บน Chrome)

**ลองดู:** กดปุ่มดินสอ พิมพ์ชื่อ แล้วกด "บันทึก" จะเห็น `SnackBar` แสดงชื่อที่พิมพ์ แต่ชื่อในหน้าโปรไฟล์ **ยังไม่เปลี่ยน** ขั้นต่อไปจะส่งค่ากลับไป

## ขั้นที่ 14: ส่งข้อมูลระหว่างหน้า

การส่งข้อมูลระหว่างหน้ามี 2 ทิศทาง

```text
ส่งไป   HomePage ──push(EditProfilePage(name: ...))──▶ EditProfilePage   (ผ่าน constructor)
ส่งกลับ HomePage ◀──pop(context, {'name': ...})────── EditProfilePage   (ผ่าน Navigator.pop)
```

### 14.1 ส่งค่าไปและรับค่ากลับ: หน้าแก้ไขโปรไฟล์

**โค้ดฉบับเต็มของ** `lib/pages/edit_profile_page.dart`

```dart
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  // ===== ส่วนที่เพิ่มใหม่: รับค่าเริ่มต้นผ่าน constructor =====
  const EditProfilePage({super.key, required this.name, required this.major});

  final String name;
  final String major;
  // ==========================

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // ===== เปลี่ยน: สร้าง controller ใน initState() =====
  late TextEditingController nameController;
  late TextEditingController majorController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    majorController = TextEditingController(text: widget.major);
  }
  // ==========================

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
                  // ===== เปลี่ยน: ส่งค่ากลับแทนการแสดง SnackBar =====
                  Navigator.pop(context, {
                    'name': nameController.text,
                    'major': majorController.text,
                  });
                  // ==========================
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
```

**เปรียบเทียบ ก่อน - หลัง (**`edit_profile_page.dart`**)**

| จุดที่เปลี่ยน        | ก่อน (ขั้นที่ 13)                                 | หลัง (ขั้นที่ 14)                                                     |
| -------------------- | ------------------------------------------------- | --------------------------------------------------------------------- |
| constructor          | `const EditProfilePage({super.key});`             | เพิ่ม `required this.name, required this.major`                       |
| ตัวแปรของ Widget     | ไม่มี                                             | `final String name;` และ `final String major;`                        |
| สร้าง controller     | `final nameController = TextEditingController();` | `late` + สร้างใน `initState()` พร้อมข้อความเดิม (`text: widget.name`) |
| ช่องพิมพ์ตอนเปิดหน้า | ว่างเปล่า                                         | มีชื่อและชั้นปีเดิมอยู่แล้ว                                           |
| ปุ่มบันทึก           | แสดง `SnackBar`                                   | `Navigator.pop(context, {...})` ปิดหน้าพร้อมส่งค่ากลับ                |

ก่อน

```dart
  const EditProfilePage({super.key});
```

```dart
  final nameController = TextEditingController();
  final majorController = TextEditingController();
```

```dart
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('ชื่อที่พิมพ์: ${nameController.text}')),
                  );
                },
```

หลัง

```dart
  const EditProfilePage({super.key, required this.name, required this.major}); // ← เปลี่ยน

  final String name; // ← เพิ่ม
  final String major; // ← เพิ่ม
```

```dart
  late TextEditingController nameController; // ← เปลี่ยน
  late TextEditingController majorController; // ← เปลี่ยน

  @override
  void initState() { // ← เพิ่ม
    super.initState();
    nameController = TextEditingController(text: widget.name);
    majorController = TextEditingController(text: widget.major);
  }
```

```dart
                onPressed: () {
                  Navigator.pop(context, { // ← เปลี่ยน
                    'name': nameController.text,
                    'major': majorController.text,
                  });
                },
```

### 14.2 ส่งชื่อเดิมไปและรับชื่อใหม่กลับ: หน้าโปรไฟล์

ต่อจากโค้ดขั้นที่ 13 ให้แก้ `lib/pages/home_page.dart` 3 จุด

1. เพิ่ม state `name` และ `major`
2. เปลี่ยน `Text` ชื่อและชั้นปีให้ใช้ตัวแปร
3. เปลี่ยน `onPressed` ของปุ่มดินสอให้ส่งค่าไปและรอรับค่ากลับ

**เปรียบเทียบ ก่อน - หลัง (`home_page.dart`)**

| จุดที่เปลี่ยน         | ก่อน (ขั้นที่ 13)                            | หลัง (ขั้นที่ 14)                                            |
| --------------------- | -------------------------------------------- | ------------------------------------------------------------ |
| state                 | `likes`, `showContact`                       | เพิ่ม `String name` และ `String major`                       |
| `Text` ชื่อ           | `const Text('สมชาย ใจดี', ...)`              | `Text(name, style: const TextStyle(...))`                    |
| `Text` ชั้นปี         | `const Text('นักศึกษาชั้นปีที่ 2 ...', ...)` | `Text(major, style: const TextStyle(...))`                   |
| เปิดหน้าแก้ไข         | `const EditProfilePage()`                    | `EditProfilePage(name: name, major: major)`                  |
| `onPressed` ปุ่มดินสอ | `() { Navigator.push(...); }`                | `() async { final result = await Navigator.push(...); ... }` |
| หลังกดบันทึก          | ชื่อไม่เปลี่ยน                               | `setState` เปลี่ยนชื่อและชั้นปีตามที่พิมพ์                   |

ก่อน

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
```

```dart
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfilePage(),
                ),
              );
            },
```

```dart
            const Text(
              'สมชาย ใจดี',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
```

หลัง

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  String name = 'สมชาย ใจดี'; // ← เพิ่ม
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์'; // ← เพิ่ม
```

```dart
            onPressed: () async { // ← เพิ่ม async
              final result = await Navigator.push<Map<String, String>>( // ← รอรับค่ากลับ
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditProfilePage(name: name, major: major), // ← ส่งค่าไป
                ),
              );
              if (result != null) { // ← เพิ่มตั้งแต่บรรทัดนี้
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                });
              } // ← ถึงบรรทัดนี้
            },
```

```dart
            Text( // ← เอา const ออก
              name, // ← ใช้ตัวแปร
              style: const TextStyle( // ← ย้าย const มาไว้ที่ TextStyle
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 4),
            Text( // ← เอา const ออก
              major, // ← ใช้ตัวแปร
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
```

**อธิบาย**

- `required this.name` บังคับว่าตอนสร้าง `EditProfilePage` ต้องส่ง `name` มาด้วยเสมอ ถ้าลืม VS Code จะขีดเส้นแดง
- ใน `State` อ่านค่าที่ส่งมาทาง constructor ผ่าน `widget.` เช่น `widget.name`
- `initState()` ทำงาน **ครั้งเดียว** ตอนหน้าเปิดขึ้นมา เหมาะกับการเตรียมค่าเริ่มต้น และต้องเรียก `super.initState()` เป็นบรรทัดแรก
- `late` บอก Dart ว่า "จะใส่ค่าทีหลังแน่นอน" (ใส่ใน `initState()`)
- `{'name': ..., 'major': ...}` คือ **Map** เก็บข้อมูลเป็นคู่ "ชื่อ: ค่า" อ่านค่าด้วย `result['name']`
- `Navigator.pop(context, ค่า)` ปิดหน้าพร้อมส่งค่ากลับไปให้หน้าที่เปิดมา
- `await` รอจนหน้าที่เปิดถูกปิด แล้วจึงได้ค่าที่ส่งกลับมา ฟังก์ชันที่มี `await` ต้องมีคำว่า `async`
- `result` เป็น `null` ได้ ถ้าผู้ใช้กดลูกศร ← กลับโดยไม่กดบันทึก จึงต้องเช็ก `if (result != null)` ก่อน
- `result['name'] ?? name` คือ ถ้าไม่มีค่า `'name'` ให้ใช้ชื่อเดิม

**ลองดู:** กดปุ่มดินสอ แก้ชื่อ กด "บันทึก" ชื่อในหน้าโปรไฟล์จะเปลี่ยนทันที แล้วลองเปิดอีกครั้งแต่กดลูกศร ← กลับ ชื่อจะไม่เปลี่ยน

### 14.3 ส่งข้อมูลไปหน้ารายละเอียดวิชา

ทำแบบเดียวกันกับหน้ารายการวิชา: แตะที่วิชาแล้วเปิดหน้ารายละเอียด โดยส่งชื่อวิชาไปผ่าน constructor

**โค้ดฉบับเต็มของ `lib/pages/subject_detail_page.dart`** (ไฟล์ใหม่)

```dart
import 'package:material_ui/material_ui.dart';

class SubjectDetailPage extends StatelessWidget {
  const SubjectDetailPage({super.key, required this.subject});

  final String subject;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject),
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
              subject,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '3 หน่วยกิต',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
```

แก้ `lib/pages/list_page.dart` 2 จุด: เพิ่ม `import` และเปลี่ยน `onTap`

**เปรียบเทียบ ก่อน - หลัง (`list_page.dart`)**

| จุดที่เปลี่ยน | ก่อน (ขั้นที่ 10)         | หลัง (ขั้นที่ 14)                                                   |
| ------------- | ------------------------- | ------------------------------------------------------------------- |
| `import`      | `material_ui` บรรทัดเดียว | เพิ่ม `import 'subject_detail_page.dart';`                          |
| เมื่อแตะวิชา  | แสดง `SnackBar`           | `Navigator.push` เปิด `SubjectDetailPage(subject: subjects[index])` |

ก่อน

```dart
import 'package:material_ui/material_ui.dart';
```

```dart
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('คุณเลือกวิชา ${subjects[index]}')),
                );
              },
```

หลัง

```dart
import 'package:material_ui/material_ui.dart';
import 'subject_detail_page.dart'; // ← เพิ่ม
```

```dart
              onTap: () {
                Navigator.push( // ← เปลี่ยน
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SubjectDetailPage(subject: subjects[index]),
                  ),
                );
              },
```

**อธิบาย**

- `SubjectDetailPage` เป็น `StatelessWidget` ได้ เพราะแค่แสดงค่าที่ได้รับมา ไม่มีอะไรเปลี่ยน (ไม่จำเป็นต้องใช้ `StatefulWidget` ทุกครั้งที่รับค่า)
- ใน `StatelessWidget` อ่านค่าได้ตรง ๆ เช่น `subject` (ไม่ต้องมี `widget.` นำหน้า)
- `mainAxisSize: MainAxisSize.min` ให้ `Column` สูงเท่าที่ลูกต้องการ จึงอยู่กลางจอพอดีเมื่อครอบด้วย `Center`
- หน้าเดียว (`SubjectDetailPage`) ใช้แสดงได้ทุกวิชา แค่ส่งชื่อวิชาต่างกันเข้าไป

## ขั้นที่ 15: รายการที่ต้องอ่าน (มินิโปรเจกต์สัปดาห์ที่ 3)

รวมทุกอย่างที่เรียนในสัปดาห์นี้: `StatefulWidget` + `TextField` + `setState` + `ListView.builder` เป็นหน้าที่ **พิมพ์เพิ่มรายการ และกดลบรายการได้**

### 15.1 สร้างหน้าใหม่ `lib/pages/reading_list_page.dart`

**โค้ดฉบับเต็มของ** `lib/pages/reading_list_page.dart` (ไฟล์ใหม่)

```dart
import 'package:material_ui/material_ui.dart';

class ReadingListPage extends StatefulWidget {
  const ReadingListPage({super.key});

  @override
  State<ReadingListPage> createState() => _ReadingListPageState();
}

class _ReadingListPageState extends State<ReadingListPage> {
  final List<String> items = ['ทบทวน Widget tree', 'อ่านเรื่อง setState'];
  final inputController = TextEditingController();

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void addItem() {
    final text = inputController.text.trim();
    if (text.isEmpty) return; // ไม่เพิ่มถ้ายังไม่ได้พิมพ์อะไร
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการที่ต้องอ่าน'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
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
          Text('ทั้งหมด ${items.length} รายการ'),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('ยังไม่มีรายการ ลองพิมพ์เพิ่มด้านบน'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(items[index]),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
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

**เปรียบเทียบ ก่อน - หลัง (เทียบกับ** `list_page.dart`**)**

| จุดที่เปลี่ยน     | `list_page.dart` (ขั้นที่ 10) | `reading_list_page.dart` (ขั้นที่ 15)                     |
| ----------------- | ----------------------------- | --------------------------------------------------------- |
| ชนิดของ Widget    | `StatelessWidget`             | `StatefulWidget`                                          |
| `List`            | `const [...]` เปลี่ยนไม่ได้   | `['...', '...']` (ไม่มี `const`) เพิ่ม/ลบได้              |
| เพิ่มรายการ       | ต้องแก้โค้ดแล้วรันใหม่        | พิมพ์ในช่อง แล้วกดปุ่ม + หรือ Enter (`items.add`)         |
| ลบรายการ          | ไม่ได้                        | กดถังขยะ (`items.removeAt(index)`)                        |
| `body`            | `ListView.builder` อย่างเดียว | `Column` = ช่องพิมพ์ + จำนวนรายการ + `Expanded(ListView)` |
| ตอนไม่มีข้อมูล    | —                             | แสดงข้อความ "ยังไม่มีรายการ"                              |
| `trailing` ของแถว | `Icon(Icons.chevron_right)`   | `IconButton` ถังขยะสีแดง                                  |

ก่อน (วิธีเดิมใน `list_page.dart`)

```dart
class ListPage extends StatelessWidget {
  ...
  final List<String> subjects = const [ // ← const: เปลี่ยนไม่ได้
    'การเขียนโปรแกรมเบื้องต้น',
    ...
  ];
```

หลัง (วิธีใหม่ใน `reading_list_page.dart`)

```dart
class _ReadingListPageState extends State<ReadingListPage> {
  final List<String> items = ['ทบทวน Widget tree', 'อ่านเรื่อง setState']; // ← ไม่มี const

  void addItem() { // ← เพิ่มรายการ
    ...
    setState(() {
      items.add(text);
    });
  }

  void removeItem(int index) { // ← ลบรายการ
    setState(() {
      items.removeAt(index);
    });
  }
```

**อธิบาย**

- `items.add(text)` เพิ่มข้อมูลต่อท้าย List และ `items.removeAt(index)` ลบข้อมูลตำแหน่งที่ `index`
- ทั้งสองอย่างต้องอยู่ใน `setState` หน้าจอจึงจะอัปเดต
- `addItem()` และ `removeItem()` คือ **เมธอดของเราเอง** แยกออกมาให้อ่านง่าย และใช้ซ้ำได้ทั้งปุ่ม + และปุ่ม Enter
- `.trim()` ตัดช่องว่างหัวท้ายออก และ `if (text.isEmpty) return;` ป้องกันการเพิ่มรายการว่าง
- `inputController.clear()` ล้างช่องพิมพ์หลังเพิ่มเสร็จ
- `onSubmitted` ทำงานเมื่อกด Enter ในช่องพิมพ์ `(_)` คือรับค่าแต่ไม่ได้ใช้
- `() => removeItem(index)` คือฟังก์ชันแบบย่อ เหมือน `() { removeItem(index); }`
- `onPressed: addItem` ส่งชื่อเมธอดไปได้เลย (ไม่มีวงเล็บ) เพราะไม่ต้องส่งค่าอะไรเพิ่ม
- `ListView` อยู่ใน `Column` ต้องครอบด้วย `Expanded` เพื่อบอกว่าใช้พื้นที่ที่เหลือทั้งหมด ถ้าไม่ครอบจะเกิด error
- `items.isEmpty ? A : B` ใช้ `? :` จากขั้นที่ 12 เลือกว่าจะแสดงข้อความหรือรายการ
- `IconButton.filled` คือปุ่มไอคอนแบบมีพื้นหลังสี

**ลองดู:** เพิ่มรายการ 2–3 อย่าง แล้วกด `R` (Hot Restart) รายการที่เพิ่มจะหายไป เพราะ state อยู่แค่ในหน่วยความจำ [สัปดาห์ที่ 4](week04.md) จะเรียนการบันทึกข้อมูลให้อยู่ถาวร

### 15.2 โค้ดฉบับสมบูรณ์ของ `lib/pages/home_page.dart`

ต่อจากโค้ดขั้นที่ 14 ให้เพิ่ม `import 'reading_list_page.dart';` และปุ่มที่สามต่อจากปุ่มวิชาที่เรียน (ส่วนที่เพิ่มใหม่มีคอมเมนต์กำกับไว้) โค้ดด้านล่างรวมทุกอย่างของขั้นที่ 11–15 แล้ว

```dart
import 'package:material_ui/material_ui.dart';
import 'edit_profile_page.dart';
import 'image_page.dart';
import 'list_page.dart';
import 'reading_list_page.dart'; // ← เพิ่มบรรทัดนี้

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
            // ===== ส่วนที่เพิ่มใหม่: ปุ่มไปหน้ารายการที่ต้องอ่าน =====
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
            // ==========================
          ],
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน     | ก่อน (ขั้นที่ 14)                                             | หลัง (ขั้นที่ 15)                         |
| ----------------- | ------------------------------------------------------------- | ----------------------------------------- |
| `import`          | `material_ui`, `edit_profile_page`, `image_page`, `list_page` | เพิ่ม `import 'reading_list_page.dart';`  |
| จำนวนปุ่มท้ายหน้า | 2 ปุ่ม (รูปที่ชอบ, วิชาที่เรียน)                              | 3 ปุ่ม (+ รายการที่ต้องอ่าน)              |
| ปุ่มใหม่ไปหน้า    | —                                                             | `ReadingListPage` ไอคอน `Icons.checklist` |
| ส่วนอื่นทั้งหมด   | state 4 ตัว, ปุ่มดินสอ, ปุ่มถูกใจ, แสดง/ซ่อนกล่อง             | เหมือนเดิม                                |

ก่อน

```dart
                icon: const Icon(Icons.list),
                label: const Text('วิชาที่เรียน'),
              ),
            ),
          ],
```

หลัง

```dart
                icon: const Icon(Icons.list),
                label: const Text('วิชาที่เรียน'),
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
                      builder: (context) => const ReadingListPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.checklist),
                label: const Text('รายการที่ต้องอ่าน'),
              ),
            ),
          ],
```

ไฟล์ `lib/main.dart` ใช้ของสัปดาห์ที่ 2 ได้เลย ไม่ต้องแก้

### โครงสร้างโปรเจกต์ฉบับสมบูรณ์

```text
lib/
├── main.dart                    ← ตั้งค่าแอป ชี้ไปที่ HomePage (ไม่ได้แก้)
└── pages/
    ├── home_page.dart           ← โปรไฟล์ (StatefulWidget) + ปุ่ม 3 ปุ่ม
    ├── edit_profile_page.dart   ← แก้ไขชื่อและชั้นปี (ใหม่)
    ├── image_page.dart          ← รูปที่ชอบ 3 รูป
    ├── list_page.dart           ← รายการวิชา (แตะเพื่อดูรายละเอียด)
    ├── subject_detail_page.dart ← รายละเอียดวิชา (ใหม่)
    └── reading_list_page.dart   ← รายการที่ต้องอ่าน เพิ่ม/ลบได้ (ใหม่)
```

```text
HomePage ──push(name, major)──▶ EditProfilePage ──pop({name, major})──▶ HomePage
HomePage ──push──▶ ImagePage
HomePage ──push──▶ ListPage ──push(subject)──▶ SubjectDetailPage
HomePage ──push──▶ ReadingListPage
```

**เปรียบเทียบ ภาพรวม ต้นสัปดาห์ - ท้ายสัปดาห์**

| หัวข้อ               | ต้นสัปดาห์ (ขั้นที่ 10) | ท้ายสัปดาห์ (ขั้นที่ 15)                                  |
| -------------------- | ----------------------- | --------------------------------------------------------- |
| จำนวนไฟล์            | 4                       | 7 (เพิ่ม 3 หน้าใน `pages/`)                               |
| จำนวนหน้า            | 3                       | 6                                                         |
| `StatefulWidget`     | ไม่มี                   | 3 หน้า (`HomePage`, `EditProfilePage`, `ReadingListPage`) |
| ผู้ใช้พิมพ์ข้อมูลได้ | ไม่ได้                  | ได้ (แก้ไขโปรไฟล์, เพิ่มรายการที่ต้องอ่าน)                |
| ส่งข้อมูลระหว่างหน้า | ไม่มี                   | ส่งไปทาง constructor, ส่งกลับทาง `Navigator.pop`          |

## ปัญหาที่เจอบ่อย

| อาการ                                               | สาเหตุ                                               | วิธีแก้                                                                  |
| --------------------------------------------------- | ---------------------------------------------------- | ------------------------------------------------------------------------ |
| กดปุ่มแล้วค่าเปลี่ยน แต่หน้าจอไม่เปลี่ยน            | แก้ค่าตัวแปรโดยไม่ได้อยู่ใน `setState`               | ครอบการแก้ค่าด้วย `setState(() { ... });`                                |
| `The method 'setState' isn't defined`               | เรียก `setState` ใน `StatelessWidget`                | เปลี่ยนเป็น `StatefulWidget` (`Ctrl + .` &gt; Convert to StatefulWidget) |
| เส้นแดงใต้ `const Text('ถูกใจ $likes')`             | ข้อความมีตัวแปรที่เปลี่ยนได้ จึงเป็น const ไม่ได้    | ลบ `const` หน้า `Text` ออก                                               |
| `Vertical viewport was given unbounded height`      | ใส่ `ListView` ใน `Column` โดยไม่ครอบ `Expanded`     | ครอบ `ListView` ด้วย `Expanded(child: ...)`                              |
| `The named parameter 'name' is required`            | สร้าง `EditProfilePage()` โดยไม่ส่งค่าที่ `required` | ส่งค่าให้ครบ `EditProfilePage(name: name, major: major)`                 |
| `Undefined name 'name'` ใน `_EditProfilePageState`  | อ่านค่าจาก constructor โดยไม่มี `widget.`            | ใช้ `widget.name`                                                        |
| `LateInitializationError`                           | ใช้ตัวแปร `late` ก่อนใส่ค่า                          | ตรวจว่าใส่ค่าใน `initState()` แล้ว                                       |
| Hot Restart (`R`) แล้วข้อมูลที่พิมพ์/เพิ่มไว้หายหมด | state อยู่แค่ในหน่วยความจำ                           | เป็นเรื่องปกติ สัปดาห์ที่ 4 จะเรียนการบันทึกข้อมูล                       |

## แบบฝึกหัดสัปดาห์ที่ 3

ทุกข้อให้แก้ต่อจากโค้ดฉบับสมบูรณ์ของขั้นที่ 15 (ลองทำเองก่อน แล้วค่อยดู[เฉลย](#เฉลยแบบฝึกหัดสัปดาห์ที่-3))

- [ ] **ปุ่มเลิกถูกใจ:** ใน `home_page.dart` เพิ่มปุ่มที่สองข้างปุ่มถูกใจ (ใช้ `Row`) กดแล้วลด `likes` ลง 1 แต่ห้ามติดลบ (ใช้ `if (likes > 0)`)
- [ ] **แสดง/ซ่อนงานอดิเรก:** ทำหัวข้องานอดิเรกให้แสดง/ซ่อนได้แบบเดียวกับข้อมูลติดต่อ (ขั้นที่ 12) โดยใช้ตัวแปร `bool` ตัวใหม่
- [ ] **แก้ไขอีเมล:** เพิ่มช่องที่ 3 ใน `edit_profile_page.dart` สำหรับอีเมล แล้วส่งค่ากลับไปแสดงในกล่องข้อมูลติดต่อ (ต้องเพิ่ม state `email` และเอา `const` ออกจาก `Column` ในกล่อง)
- [ ] **ล้างทั้งหมด:** ใน `reading_list_page.dart` เพิ่มปุ่มถังขยะบน `AppBar` (`actions:`) กดแล้วลบทุกรายการ (`items.clear()`)
- [ ] **ท้าทาย:** ใน `reading_list_page.dart` ให้แตะที่รายการแล้วขีดฆ่าข้อความ (`TextDecoration.lineThrough`) เพื่อบอกว่าอ่านแล้ว คำใบ้: เก็บรายการที่อ่านแล้วไว้ใน `Set<int>` หรือ `List<bool>` อีกตัว

**คำถามทบทวน**

1. `StatelessWidget` กับ `StatefulWidget` ต่างกันอย่างไร และเมื่อไรควรใช้แบบไหน
2. ถ้าแก้ค่าตัวแปรโดยไม่เรียก `setState` จะเกิดอะไรขึ้น เพราะอะไร
3. ทำไม `Text('ถูกใจ $likes')` ใส่ `const` ไม่ได้ แต่ `Text('งานอดิเรก')` ใส่ได้
4. `initState()` กับ `dispose()` ทำงานตอนไหน และเราใช้ทำอะไรในสัปดาห์นี้
5. ส่งข้อมูล "ไป" หน้าใหม่ กับส่งข้อมูล "กลับ" หน้าเดิม ใช้วิธีต่างกันอย่างไร
6. ทำไม `ListView` ใน `Column` ต้องครอบด้วย `Expanded`

## เฉลยแบบฝึกหัดสัปดาห์ที่ 3

> เฉลยเป็นแค่ **ตัวอย่างหนึ่ง** ถ้าเขียนต่างจากนี้แต่ทำงานได้ถูกต้องก็ใช้ได้ กด "ดูเฉลย" เพื่อเปิดดูทีละข้อ

### ข้อ 1: ปุ่มเลิกถูกใจ

ดูเฉลย

แก้ `lib/pages/home_page.dart` เอา `OutlinedButton.icon` ปุ่มถูกใจเดิมไปใส่ใน `Row` แล้วเพิ่มปุ่มที่สองต่อท้าย

ก่อน

```dart
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
              },
              icon: const Icon(Icons.favorite, color: Colors.red),
              label: Text('ถูกใจ $likes'),
            ),
            const SizedBox(height: 24),
```

หลัง

```dart
            const SizedBox(height: 12),
            Row( // ← เพิ่ม Row ครอบ
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      likes++;
                    });
                  },
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  label: Text('ถูกใจ $likes'),
                ),
                const SizedBox(width: 12), // ← เพิ่มตั้งแต่บรรทัดนี้
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      if (likes > 0) {
                        likes--;
                      }
                    });
                  },
                  icon: const Icon(Icons.heart_broken),
                  label: const Text('เลิกถูกใจ'),
                ), // ← ถึงบรรทัดนี้
              ],
            ),
            const SizedBox(height: 24),
```

**อธิบาย**

- `likes--` คือลดค่าลง 1 (เหมือน `likes = likes - 1`)
- `if (likes > 0)` ลดค่าเฉพาะตอนที่ยังมากกว่า 0 ตัวเลขจึงไม่ติดลบ
- ปุ่ม "เลิกถูกใจ" ใส่ `const` หน้า `Text` ได้ เพราะข้อความไม่เปลี่ยน

**ทำเพิ่ม (ไม่บังคับ):** ถ้าให้ `onPressed` เป็น `null` ปุ่มจะเป็นสีเทากดไม่ได้ จึงเขียนแบบนี้ได้ด้วย `onPressed: likes > 0 ? () { setState(() { likes--; }); } : null,`

### ข้อ 2: แสดง/ซ่อนงานอดิเรก

ดูเฉลย

แก้ `lib/pages/home_page.dart` 2 จุด

1. เพิ่ม state ตัวใหม่

```dart
class _HomePageState extends State<HomePage> {
  int likes = 0;
  bool showContact = true;
  bool showHobbies = true; // ← เพิ่ม
  String name = 'สมชาย ใจดี';
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';
```

2. เปลี่ยนหัวข้องานอดิเรกเป็น `Row` แบบเดียวกับหัวข้อข้อมูลติดต่อ แล้วครอบรายการด้วย `if (showHobbies)`

ก่อน

```dart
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
```

หลัง

```dart
            const SizedBox(height: 24),
            Row( // ← เปลี่ยนหัวข้อเป็น Row + ปุ่มลูกศร
              children: [
                const Text(
                  'งานอดิเรก',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    setState(() {
                      showHobbies = !showHobbies;
                    });
                  },
                  icon: Icon(
                    showHobbies ? Icons.expand_less : Icons.expand_more,
                  ),
                ),
              ],
            ),
            if (showHobbies) // ← แสดงเฉพาะตอน showHobbies เป็น true
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• เล่นฟุตบอล', style: TextStyle(fontSize: 16)),
                  Text('• ถ่ายรูป', style: TextStyle(fontSize: 16)),
                  Text('• เขียนโปรแกรม', style: TextStyle(fontSize: 16)),
                ],
              ),
            const SizedBox(height: 32),
```

**อธิบาย**

- `if` ใน `children` ควบคุมได้ **Widget เดียว** จึงต้องเอา `Text` 3 บรรทัดไปรวมไว้ใน `Column` ก่อน
- `crossAxisAlignment: CrossAxisAlignment.start` ทำให้ข้อความชิดซ้ายเหมือนเดิม
- `SizedBox(height: 8)` เดิมเอาออกได้ เพราะ `IconButton` มีระยะห่างรอบตัวอยู่แล้ว
- ใช้ตัวแปรแยก (`showHobbies`) จากของข้อมูลติดต่อ (`showContact`) ทั้งสองส่วนจึงเปิด/ปิดแยกกันได้

### ข้อ 3: แก้ไขอีเมล

ดูเฉลย

`**lib/pages/edit_profile_page.dart**` เพิ่ม `email` ทุกจุดที่มี `major` (ส่วนที่ไม่เกี่ยวย่อไว้ด้วย `...`)

```dart
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    super.key,
    required this.name,
    required this.major,
    required this.email, // ← เพิ่ม
  });

  final String name;
  final String major;
  final String email; // ← เพิ่ม
  ...
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController majorController;
  late TextEditingController emailController; // ← เพิ่ม

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    majorController = TextEditingController(text: widget.major);
    emailController = TextEditingController(text: widget.email); // ← เพิ่ม
  }

  @override
  void dispose() {
    nameController.dispose();
    majorController.dispose();
    emailController.dispose(); // ← เพิ่ม (อย่าลืม!)
    super.dispose();
  }
```

```dart
            TextField(
              controller: majorController,
              ...
            ),
            const SizedBox(height: 16), // ← เพิ่มตั้งแต่บรรทัดนี้
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'อีเมล',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ), // ← ถึงบรรทัดนี้
            const SizedBox(height: 24),
```

```dart
                  Navigator.pop(context, {
                    'name': nameController.text,
                    'major': majorController.text,
                    'email': emailController.text, // ← เพิ่ม
                  });
```

`**lib/pages/home_page.dart**` แก้ 3 จุด

1. เพิ่ม state `email`

```dart
  String major = 'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์';
  String email = 'somchai.jaidee@example.com'; // ← เพิ่ม
```

2. ส่งอีเมลไป และรับอีเมลกลับ

```dart
              final result = await Navigator.push<Map<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfilePage(
                    name: name,
                    major: major,
                    email: email, // ← เพิ่ม
                  ),
                ),
              );
              if (result != null) {
                setState(() {
                  name = result['name'] ?? name;
                  major = result['major'] ?? major;
                  email = result['email'] ?? email; // ← เพิ่ม
                });
              }
```

3. เอา `const` ออกจาก `Column` ในกล่องข้อมูลติดต่อ แล้วย้าย `const` ไปไว้ที่ Widget ลูกที่ไม่เปลี่ยน

```dart
                child: Column( // ← เอา const ออก
                  children: [
                    Row( // ← แถวนี้มีตัวแปร จึงไม่มี const
                      children: [
                        const Icon(Icons.email, color: Colors.blue),
                        const SizedBox(width: 12),
                        Expanded(child: Text(email)), // ← ใช้ตัวแปร
                      ],
                    ),
                    const SizedBox(height: 12), // ← เพิ่ม const
                    const Row( // ← เพิ่ม const
                      children: [
                        Icon(Icons.phone, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(child: Text('081-234-5678')),
                      ],
                    ),
                    const SizedBox(height: 12), // ← เพิ่ม const
                    const Row( // ← เพิ่ม const
                      children: [
                        Icon(Icons.location_on, color: Colors.blue),
                        SizedBox(width: 12),
                        Expanded(child: Text('กรุงเทพมหานคร')),
                      ],
                    ),
                  ],
                ),
```

**อธิบาย**

- ทำตามรูปแบบเดิมของ `name` และ `major` ทุกขั้น: constructor → `initState()` → `dispose()` → `TextField` → `Navigator.pop` → `setState`
- `keyboardType: TextInputType.emailAddress` ให้มือถือแสดงแป้นพิมพ์ที่มีปุ่ม `@`
- `const` ที่ `Column` ทำให้ทุกอย่างข้างในต้องเป็น `const` ด้วย พอมี `Text(email)` ที่เปลี่ยนได้ จึงต้องเอา `const` ออกจาก `Column` และจาก `Row` แถวอีเมล
- แถวโทรศัพท์และที่อยู่ยังไม่เปลี่ยน จึงใส่ `const` แยกทีละแถวได้ (ถ้าไม่ใส่ก็ทำงานได้ แต่ VS Code จะขีดเส้นสีฟ้าแนะนำให้ใส่)

### ข้อ 4: ล้างทั้งหมด

ดูเฉลย

แก้ `AppBar` ใน `lib/pages/reading_list_page.dart`

```dart
      appBar: AppBar(
        title: const Text('รายการที่ต้องอ่าน'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [ // ← เพิ่มตั้งแต่บรรทัดนี้
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'ล้างทั้งหมด',
            onPressed: () {
              setState(() {
                items.clear();
              });
            },
          ),
        ], // ← ถึงบรรทัดนี้
      ),
```

**อธิบาย**

- `items.clear()` ลบทุกรายการใน List ทีเดียว ต้องอยู่ใน `setState` เหมือน `add` และ `removeAt`
- พอ List ว่าง เงื่อนไข `items.isEmpty ? ... : ...` ที่มีอยู่แล้วจะแสดงข้อความ "ยังไม่มีรายการ" ให้เอง
- `Icons.delete_sweep` คือถังขยะแบบ "กวาดทิ้งทั้งหมด" ใช้ `Icons.delete` ธรรมดาก็ได้

**ทำเพิ่ม (ไม่บังคับ):** `onPressed: items.isEmpty ? null : () { ... },` ทำให้ปุ่มกดไม่ได้เมื่อไม่มีรายการ

### ข้อ 5 (ท้าทาย): แตะเพื่อขีดฆ่ารายการที่อ่านแล้ว

ดูเฉลย

ใช้ `List<bool>` ชื่อ `done` คู่กับ `items` โดย `done[0]` บอกว่ารายการ `items[0]` อ่านแล้วหรือยัง ทุกครั้งที่แก้ `items` ต้องแก้ `done` ด้วยเสมอ ทั้งสอง List จึงยาวเท่ากันตลอด

แก้ `lib/pages/reading_list_page.dart` (ต่อจากข้อ 4)

```dart
class _ReadingListPageState extends State<ReadingListPage> {
  final List<String> items = ['ทบทวน Widget tree', 'อ่านเรื่อง setState'];
  final List<bool> done = [false, false]; // ← เพิ่ม: ยาวเท่ากับ items
  final inputController = TextEditingController();
  ...

  void addItem() {
    final text = inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      items.add(text);
      done.add(false); // ← เพิ่ม: รายการใหม่ยังไม่ได้อ่าน
    });
    inputController.clear();
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
      done.removeAt(index); // ← เพิ่ม: ลบตำแหน่งเดียวกัน
    });
  }

  void toggleDone(int index) { // ← เพิ่มเมธอดใหม่
    setState(() {
      done[index] = !done[index];
    });
  }
```

ปุ่มล้างทั้งหมดจากข้อ 4 ต้องล้าง `done` ด้วย

```dart
              setState(() {
                items.clear();
                done.clear(); // ← เพิ่ม
              });
```

แก้ `ListTile` ใน `itemBuilder`

```dart
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(
                            items[index],
                            style: TextStyle( // ← เพิ่ม style
                              decoration: done[index]
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: done[index] ? Colors.grey : null,
                            ),
                          ),
                          onTap: () => toggleDone(index), // ← เพิ่ม
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => removeItem(index),
                          ),
                        ),
```

**อธิบาย**

- `TextDecoration.lineThrough` คือขีดฆ่ากลางข้อความ ถ้าเป็น `null` คือไม่ตกแต่ง (ข้อความปกติ)
- `color: done[index] ? Colors.grey : null` ทำให้รายการที่อ่านแล้วเป็นสีเทา `null` คือใช้สีปกติ
- `TextStyle(...)` ตรงนี้ใส่ `const` ไม่ได้ เพราะค่าขึ้นกับ `done[index]`
- `onTap` ของ `ListTile` ทำงานเมื่อแตะที่แถว ส่วนปุ่มถังขยะ (`trailing`) ยังกดลบแยกได้ตามเดิม

**ทำไมไม่ใช้ `Set<int>`:** ถ้าเก็บเลขตำแหน่งที่อ่านแล้ว เช่น `{2}` แล้วลบรายการที่ 0 ทุกรายการจะเลื่อนขึ้นหนึ่งตำแหน่ง แต่ใน Set ยังเป็น `{2}` อยู่ เครื่องหมายขีดฆ่าจึงไปติดผิดรายการ ถ้าจะใช้ `Set<int>` ต้องปรับเลขใน Set ทุกครั้งที่ลบ ซึ่งยุ่งกว่า `List<bool>` ที่ `removeAt` ตำแหน่งเดียวกันได้เลย (สัปดาห์ที่ 4 จะเรียนการสร้าง class เก็บ "ชื่อ + อ่านแล้วหรือยัง" ไว้ด้วยกัน ซึ่งเป็นวิธีที่ดีที่สุด)

### เฉลยคำถามทบทวน

ดูเฉลย

1. `StatelessWidget` หน้าตาคงที่ แสดงตามค่าที่ได้รับมาเท่านั้น ส่วน `StatefulWidget` มี state ที่เปลี่ยนได้ระหว่างใช้งาน และแยกเป็น 2 class ใช้ `StatefulWidget` เมื่อหน้าจอต้องเปลี่ยนตามการกดหรือการพิมพ์ หรือต้องมี controller ที่ต้อง `dispose()` นอกนั้นใช้ `StatelessWidget` (เช่น `SubjectDetailPage` ที่รับค่ามาแสดงอย่างเดียว)
2. ค่าตัวแปรเปลี่ยนจริง แต่หน้าจอไม่เปลี่ยน เพราะ Flutter ไม่รู้ว่าต้องเรียก `build()` ใหม่ `setState()` คือคำสั่งที่บอก Flutter ว่า state เปลี่ยนแล้วให้วาดหน้าจอใหม่
3. `const` ใช้ได้เฉพาะค่าที่รู้แน่นอนตั้งแต่ตอนเขียนโค้ดและไม่มีวันเปลี่ยน `'งานอดิเรก'` เป็นข้อความตายตัวจึงเป็น `const` ได้ แต่ `'ถูกใจ $likes'` ขึ้นกับค่า `likes` ที่เปลี่ยนตอนแอปทำงาน จึงเป็น `const` ไม่ได้
4. `initState()` ทำงานครั้งเดียวตอนหน้าเปิดขึ้นมา (ก่อน `build()` ครั้งแรก) ใช้สร้าง `TextEditingController` พร้อมข้อความเดิมจาก `widget.name` ส่วน `dispose()` ทำงานครั้งเดียวตอนหน้าถูกปิด ใช้คืนหน่วยความจำของ controller
5. ส่ง "ไป" ใช้ constructor (`required this.name`) แล้วส่งค่าตอนสร้างหน้า `EditProfilePage(name: name, ...)` ส่ง "กลับ" ใช้ `Navigator.pop(context, ค่า)` ฝั่งที่เปิดหน้าต้องใช้ `await Navigator.push(...)` ใน `async` เพื่อรอรับค่า และต้องเช็ก `null` เผื่อผู้ใช้กดกลับโดยไม่บันทึก
6. `Column` ยอมให้ลูกสูงได้ไม่จำกัด ส่วน `ListView` เลื่อนได้จึงอยากสูงไม่จำกัดเช่นกัน Flutter จึงคำนวณความสูงไม่ได้และเกิด error `Expanded` กำหนดให้ `ListView` สูงเท่ากับพื้นที่ที่เหลือใน `Column` พอดี

## สัปดาห์หน้า

สัปดาห์ที่ 4 จะทำให้ข้อมูลเป็น "ข้อมูลจริง": สร้าง class เก็บข้อมูลวิชา (Model), ฟอร์มที่ตรวจสอบข้อมูลก่อนบันทึก, บันทึกข้อมูลให้อยู่ถาวรแม้ปิดแอป และดึงข้อมูลจากอินเทอร์เน็ต → [สัปดาห์ที่ 4](week04.md)
