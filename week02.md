# สัปดาห์ที่ 2: รูปภาพ ปุ่ม และหลายหน้า

**เป้าหมาย:** ต่อยอดหน้าโปรไฟล์จาก[สัปดาห์ที่ 1](week-01.md) ให้เป็น **แอป 3 หน้า** ที่กดปุ่มไปมาระหว่างหน้าได้ และแยกไฟล์แต่ละหน้าอย่างเป็นระเบียบ

| ขั้น | หัวข้อ | สิ่งที่ได้เรียน |
| --- | --- | --- |
| 6 | กล่องข้อมูลติดต่อ | `Container`, `BoxDecoration`, `Row`, `Icon`, `Expanded` |
| 7 | รูปโปรไฟล์ | `CircleAvatar`, `Image.asset`, `pubspec.yaml`, `SingleChildScrollView` |
| 8 | แยกไฟล์ | `import`, โฟลเดอร์ `lib/pages/` |
| 9 | หน้ารูปภาพ + เปลี่ยนหน้า | `ElevatedButton`, `Navigator.push`, `Navigator.pop`, `Image.network` |
| 10 | หน้ารายการข้อมูล | `ListView.builder`, `Card`, `ListTile`, `SnackBar` |

**เริ่มต้น:** ใช้โค้ด `lib/main.dart` จาก[ขั้นที่ 5](week-01.md#ขั้นที่-5-หน้าโปรไฟล์-มินิโปรเจกต์สัปดาห์ที่-1)

---

## ขั้นที่ 6: กล่องข้อมูลติดต่อด้วย Container และ Row

- `Row` เรียงลูกจากซ้ายไปขวา (ส่วน `Column` เรียงจากบนลงล่าง)
- `Container` คือกล่องที่ใส่สีพื้นหลัง ขอบมน และระยะขอบด้านในได้

**โค้ดฉบับเต็มของ `lib/main.dart`**

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('โปรไฟล์ของฉัน'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              const SizedBox(height: 24),

              // ===== ส่วนที่เพิ่มใหม่: กล่องข้อมูลติดต่อ =====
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
              // ===== จบส่วนที่เพิ่มใหม่ =====

              const SizedBox(height: 24),
              const Text(
                'งานอดิเรก',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('• เล่นฟุตบอล', style: TextStyle(fontSize: 16)),
              const Text('• ถ่ายรูป', style: TextStyle(fontSize: 16)),
              const Text('• เขียนโปรแกรม', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
```

**อธิบาย**

- `BoxDecoration` กำหนดหน้าตาของ `Container` เช่น สี (`color`) และขอบมน (`borderRadius`)
- `Colors.blue.shade50` คือสีฟ้าอ่อนมาก ค่า shade มีตั้งแต่ 50 (อ่อนสุด) ถึง 900 (เข้มสุด)
- `Icons.email` เป็นไอคอนสำเร็จรูป ค้นหาไอคอนอื่นได้ที่ [fonts.google.com/icons](https://fonts.google.com/icons)
- `Expanded` ให้ข้อความใช้พื้นที่ที่เหลือทั้งหมดใน `Row` ถ้าข้อความยาวจะตัดขึ้นบรรทัดใหม่แทนการล้นจอ

**ทำไม `const` ย้ายที่?** `Colors.blue.shade50` และ `BorderRadius.circular(12)` เป็น const ไม่ได้ `Container` และ `Padding` ที่ครอบอยู่จึงเป็น const ไม่ได้ด้วย เราเลยย้าย `const` ไปใส่ที่ลูกแต่ละตัวแทน

**ลองดู (สำคัญ):** ลบ `Expanded(...)` ที่ครอบอีเมลออก ให้เหลือแค่ `Text(...)` แล้วเปลี่ยนอีเมลเป็นข้อความยาวมาก ๆ จะเห็น **แถบลายเหลืองดำ** ทางขวา แปลว่า Widget ล้นจอ (overflow) ซึ่งเป็น error ที่มือใหม่เจอบ่อยที่สุด แก้ได้ด้วยการใส่ `Expanded` กลับคืน

---

## ขั้นที่ 7: เพิ่มรูปโปรไฟล์

### 7.1 รูปจากอินเทอร์เน็ต

ใช้ `CircleAvatar` ทำรูปวงกลม และเปลี่ยน `Padding` เป็น `SingleChildScrollView` เพื่อให้เลื่อนหน้าจอได้เมื่อเนื้อหายาวเกินจอ

**โค้ดฉบับเต็มของ `lib/main.dart`**

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('โปรไฟล์ของฉัน'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        // เปลี่ยนจาก Padding เป็น SingleChildScrollView
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== ส่วนที่เพิ่มใหม่: รูปโปรไฟล์ =====
              const Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                    'https://picsum.photos/id/64/300/300',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // ===== จบส่วนที่เพิ่มใหม่ =====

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
            ],
          ),
        ),
      ),
    );
  }
}
```

**อธิบาย**

- `CircleAvatar` ตัดรูปเป็นวงกลม `radius: 60` คือรัศมี 60 (เส้นผ่านศูนย์กลาง 120)
- `NetworkImage` โหลดรูปจาก URL ต้องต่ออินเทอร์เน็ต
- `Center` ครอบ `CircleAvatar` ไว้ ให้รูปอยู่กลางแม้ `Column` จะจัดลูกชิดซ้าย
- `SingleChildScrollView` ทำให้เลื่อนขึ้นลงได้ ถ้าไม่ใส่และเนื้อหายาวเกินจอ จะเกิดแถบเหลืองดำด้านล่าง

### 7.2 (ไม่บังคับ) ใช้รูปของตัวเองจากในโปรเจกต์

1. สร้างโฟลเดอร์ `assets/images/` ไว้ระดับเดียวกับ `lib/` แล้ววางรูปชื่อ `profile.jpg`
2. เปิด `pubspec.yaml` หาส่วน `flutter:` แล้วเพิ่ม `assets:` (**ระวังการเว้นวรรค** `assets:` ต้องเยื้อง 2 ช่อง และ `- assets/images/` เยื้อง 4 ช่อง ห้ามใช้ Tab)

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
```

3. เปลี่ยน `NetworkImage(...)` เป็น `AssetImage(...)`

```dart
              const Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),
              ),
```

4. **หยุดแอป** แล้วรัน `flutter run` ใหม่ (Hot Reload ไม่โหลดไฟล์ asset ที่เพิ่มใหม่)

> ถ้าต้องการใช้รูปแบบสี่เหลี่ยมแทนวงกลม ใช้ `Image.network('URL')` หรือ `Image.asset('assets/images/profile.jpg')` ได้เลย

---

## ขั้นที่ 8: แยกไฟล์

ไฟล์ `main.dart` เริ่มยาวแล้ว และเรากำลังจะเพิ่มอีก 2 หน้า จึงควรแยกแต่ละหน้าไว้ในไฟล์ของตัวเอง

1. สร้างโฟลเดอร์ `lib/pages/`
2. สร้างไฟล์ `lib/pages/home_page.dart` แล้วย้าย `Scaffold` ทั้งก้อนไปไว้ในนั้น
3. แก้ `main.dart` ให้เหลือแค่การตั้งค่าแอป

```text
lib/
├── main.dart
└── pages/
    └── home_page.dart
```

**โค้ดฉบับเต็มของ `lib/main.dart`** (สั้นลงมาก)

```dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile App',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const HomePage(),
    );
  }
}
```

**โค้ดฉบับเต็มของ `lib/pages/home_page.dart`**

```dart
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
          ],
        ),
      ),
    );
  }
}
```

**อธิบาย**

- ทุกไฟล์ที่ใช้ Widget ต้องมี `import 'package:flutter/material.dart';` ของตัวเอง
- `import 'pages/home_page.dart';` ใน `main.dart` คือเส้นทางนับจากโฟลเดอร์ `lib/` ที่ไฟล์ `main.dart` อยู่
- ตั้งชื่อไฟล์แบบ `snake_case` (`home_page.dart`) และชื่อ class แบบ `PascalCase` (`HomePage`)
- หน้าจอต้องหน้าตา **เหมือนขั้นที่ 7 ทุกอย่าง** เพราะเราแค่ย้ายโค้ด ไม่ได้เปลี่ยนอะไร

**ทำไมต้องแยกไฟล์ก่อนทำปุ่มเปลี่ยนหน้า?** `Navigator` ต้องใช้ `context` ที่อยู่ **ใต้** `MaterialApp` ถ้าเขียนปุ่มไว้ใน `MyApp` ตรง ๆ แบบเดิม จะได้ error `Navigator operation requested with a context that does not include a Navigator` เมื่อแยกหน้าเป็น `HomePage` แล้ว `context` ใน `build()` ของ `HomePage` จะอยู่ใต้ `MaterialApp` จึงใช้ได้

---

## ขั้นที่ 9: หน้ารูปภาพ และปุ่มเปลี่ยนหน้า

### 9.1 สร้างหน้าใหม่ `lib/pages/image_page.dart`

```dart
import 'package:flutter/material.dart';

class ImagePage extends StatelessWidget {
  const ImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รูปที่ชอบ'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://picsum.photos/id/1015/600/400',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://picsum.photos/id/1025/600/400',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://picsum.photos/id/1043/600/400',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // กลับไปหน้าก่อนหน้า
              },
              child: const Text('กลับหน้าโปรไฟล์'),
            ),
          ],
        ),
      ),
    );
  }
}
```

**อธิบาย**

- `Image.network` แสดงรูปสี่เหลี่ยมจาก URL
- `ClipRRect` ตัดมุมรูปให้โค้งมน
- `fit: BoxFit.cover` ให้รูปเต็มกรอบโดยไม่บิดเบี้ยว (ตัดส่วนที่เกินทิ้ง)
- `Navigator.pop(context)` ปิดหน้านี้แล้วกลับไปหน้าก่อนหน้า
- ปุ่มลูกศร ← บน AppBar **ขึ้นมาเองอัตโนมัติ** เมื่อหน้านี้ถูกเปิดด้วย `Navigator.push` จึงมีวิธีกลับ 2 ทาง

### 9.2 เพิ่มปุ่มใน `lib/pages/home_page.dart`

เพิ่ม `import` บรรทัดที่ 2 และเพิ่มปุ่มต่อท้ายใน `children` ของ `Column` (หลัง `Text('• เขียนโปรแกรม')`)

```dart
import 'package:flutter/material.dart';
import 'image_page.dart'; // ← เพิ่มบรรทัดนี้
```

```dart
            const Text('• เขียนโปรแกรม', style: TextStyle(fontSize: 16)),

            // ===== ส่วนที่เพิ่มใหม่: ปุ่มไปหน้ารูปภาพ =====
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity, // ให้ปุ่มกว้างเต็มจอ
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
            // ===== จบส่วนที่เพิ่มใหม่ =====
          ],
```

**อธิบาย**

- `ElevatedButton.icon` คือปุ่มที่มีไอคอนและข้อความ (ถ้าไม่ต้องการไอคอน ใช้ `ElevatedButton` แบบในหน้ารูปภาพ)
- `onPressed` คือฟังก์ชันที่ทำงานเมื่อกดปุ่ม
- `Navigator.push(context, MaterialPageRoute(builder: ...))` เปิดหน้าใหม่ซ้อนขึ้นมา
- `import 'image_page.dart';` ไม่ต้องมี `pages/` นำหน้า เพราะ `home_page.dart` อยู่ในโฟลเดอร์ `pages/` เดียวกันอยู่แล้ว

**แนวคิด: หน้าจอซ้อนกันเหมือนกองกระดาษ (stack)**

```text
push(ImagePage)               pop()
┌─────────────┐
│  ImagePage  │  ← บนสุด      ┌─────────────┐
├─────────────┤               │  HomePage   │  ← กลับมาเห็น
│  HomePage   │               └─────────────┘
└─────────────┘
```

---

## ขั้นที่ 10: หน้ารายการข้อมูล

เมื่อมีข้อมูลหลายรายการ ให้เก็บไว้ใน `List` แล้วใช้ `ListView.builder` สร้างแถวให้อัตโนมัติ ไม่ต้องเขียน `Text` ซ้ำทีละบรรทัด

### 10.1 สร้างหน้าใหม่ `lib/pages/list_page.dart`

```dart
import 'package:flutter/material.dart';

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
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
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
```

**อธิบาย**

- `ListView.builder` สร้างแถวตามจำนวน `itemCount` และเรียก `itemBuilder` ทีละแถว
- `index` คือลำดับของแถว เริ่มที่ 0 จึงต้อง `+ 1` เวลาแสดงเลขลำดับ
- `ListTile` คือแถวสำเร็จรูป มีช่อง `leading` (ซ้าย), `title`, `subtitle` และ `trailing` (ขวา)
- `Card` ทำกรอบมีเงาให้แต่ละแถว
- `SnackBar` คือแถบข้อความเล็ก ๆ ที่โผล่ขึ้นจากด้านล่างแล้วหายไปเอง
- `ListView` เลื่อนได้ในตัว จึงไม่ต้องครอบด้วย `SingleChildScrollView`

### 10.2 โค้ดฉบับสมบูรณ์ของ `lib/pages/home_page.dart`

เพิ่ม `import 'list_page.dart';` และปุ่มที่สองต่อจากปุ่มรูปภาพ

```dart
import 'package:flutter/material.dart';
import 'image_page.dart';
import 'list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

            // ===== ส่วนที่เพิ่มใหม่: ปุ่มไปหน้ารายการวิชา =====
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
            // ===== จบส่วนที่เพิ่มใหม่ =====
          ],
        ),
      ),
    );
  }
}
```

ไฟล์ `lib/main.dart` ใช้ของขั้นที่ 8 ได้เลย ไม่ต้องแก้

### โครงสร้างโปรเจกต์ฉบับสมบูรณ์

```text
lib/
├── main.dart              ← ตั้งค่าแอป ชี้ไปที่ HomePage
└── pages/
    ├── home_page.dart     ← โปรไฟล์ + ปุ่ม 2 ปุ่ม
    ├── image_page.dart    ← รูปที่ชอบ 3 รูป
    └── list_page.dart     ← รายการวิชา
```

```text
HomePage ──push──▶ ImagePage ──pop──▶ HomePage
HomePage ──push──▶ ListPage  ──pop (ปุ่ม ←)──▶ HomePage
```

---

## ปัญหาที่เจอบ่อย

| อาการ | สาเหตุ | วิธีแก้ |
| --- | --- | --- |
| แถบลายเหลืองดำที่ขอบจอ | Widget ล้นจอ (overflow) | แนวนอน: ครอบด้วย `Expanded` / แนวตั้ง: ใช้ `SingleChildScrollView` |
| เส้นแดงใต้คำว่า `const` | ใส่ `const` ให้ Widget ที่มีค่าไม่คงที่ | ลบ `const` ตัวนั้น แล้วย้ายไปใส่ที่ลูกแทน |
| `Unable to load asset` | ยังไม่ลงทะเบียนใน `pubspec.yaml` หรือชื่อไฟล์ผิด | ตรวจชื่อไฟล์และการเว้นวรรค แล้วรันแอปใหม่ |
| รูปจากเน็ตไม่ขึ้น | ไม่มีอินเทอร์เน็ต หรือ URL ผิด | ลองเปิด URL ในเบราว์เซอร์ |
| `Target of URI doesn't exist` | เส้นทาง `import` ผิด | ตรวจชื่อไฟล์และโฟลเดอร์ |
| `Navigator operation requested with a context that does not include a Navigator` | เรียก `Navigator` จาก `context` ที่อยู่เหนือ `MaterialApp` | ย้ายปุ่มไปไว้ใน Widget หน้า เช่น `HomePage` (ขั้นที่ 8) |

---

## แบบฝึกหัดสัปดาห์ที่ 2

- [ ] เปลี่ยนรูปโปรไฟล์เป็นรูปของตัวเองด้วย `AssetImage` (ขั้นที่ 7.2)
- [ ] เพิ่มแถวข้อมูลติดต่อแถวที่ 4 เช่น Facebook หรือ Line พร้อมไอคอน
- [ ] เปลี่ยนรูปในหน้ารูปภาพเป็นรูปที่ตัวเองชอบ 4 รูป
- [ ] เปลี่ยนรายการวิชาในหน้ารายการเป็นรายชื่อเพื่อน 5 คน
- [ ] **ท้าทาย:** สร้างหน้าที่ 4 `contact_page.dart` และปุ่มที่สามในหน้าโปรไฟล์เพื่อไปหน้านั้น

**คำถามทบทวน**

1. `Row` กับ `Column` ต่างกันอย่างไร
2. ถ้าไม่ใส่ `Expanded` ใน `Row` ที่มีข้อความยาว จะเกิดอะไรขึ้น
3. `Navigator.push` กับ `Navigator.pop` ทำหน้าที่อะไร
4. ทำไมหน้ารายการใช้ `ListView.builder` แทนการเขียน `Text` ทีละบรรทัด
