# สัปดาห์ที่ 1: รู้จัก Flutter และสร้างหน้าแรก

**เป้าหมาย:** จบสัปดาห์นี้ ผู้เรียนจะมี **หน้าโปรไฟล์ของตัวเอง 1 หน้า** ที่มี AppBar ชื่อ ข้อมูลส่วนตัว และงานอดิเรก

| ขั้น | หัวข้อ | สิ่งที่ได้เรียน |
| --- | --- | --- |
| 1 | Hello World | `main()`, `runApp()`, `MaterialApp` |
| 2 | สร้าง Widget ของตัวเอง | `StatelessWidget`, `build()`, Hot Reload |
| 3 | โครงหน้าจอ | `Scaffold`, `AppBar`, `ThemeData` |
| 4 | ตกแต่งข้อความ | `Text`, `TextStyle` |
| 5 | หน้าโปรไฟล์ (มินิโปรเจกต์) | `Column`, `SizedBox`, `Padding` |

---

## Dart เท่าที่ต้องรู้ก่อนเริ่ม

```dart
void main() {
  // ตัวแปร
  String name = 'สมชาย';
  int age = 20;
  double height = 172.5;
  bool isStudent = true;

  // final = กำหนดค่าครั้งเดียว เปลี่ยนไม่ได้
  final String school = 'มหาวิทยาลัยตัวอย่าง';

  // List
  List<String> hobbies = ['ฟุตบอล', 'ถ่ายรูป', 'เขียนโปรแกรม'];

  // แทรกตัวแปรในข้อความด้วย $ หรือ ${}
  print('ชื่อ $name อายุ $age ปี');
  print('งานอดิเรกมี ${hobbies.length} อย่าง');
}

// ฟังก์ชัน
int add(int a, int b) {
  return a + b;
}
```

ทดลองรันโค้ด Dart ได้ที่ [dartpad.dev](https://dartpad.dev) โดยไม่ต้องติดตั้งอะไร

---

## ขั้นที่ 1: Hello World

สร้างโปรเจกต์ใหม่ (ชื่อโปรเจกต์ใช้ตัวพิมพ์เล็กและ `_` เท่านั้น)

```bash
flutter create my_profile_app
cd my_profile_app
flutter run
```

เปิดไฟล์ `lib/main.dart` **ลบโค้ดเดิมทั้งหมด** แล้วพิมพ์โค้ดนี้แทน

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Center(
        child: Text('Hello World'),
      ),
    ),
  );
}
```

**อธิบาย**

- `import 'package:flutter/material.dart';` นำชุด Widget แบบ Material Design เข้ามาใช้
- `main()` คือจุดเริ่มต้นของทุกโปรแกรม Dart
- `runApp()` รับ Widget ตัวบนสุดมาวาดลงบนจอ
- `MaterialApp` คือโครงของแอป `home` คือหน้าแรกที่จะแสดง
- `Center` จัดลูก (`child`) ไว้กึ่งกลางจอ
- `Text` แสดงข้อความ

**สังเกต:** ตัวอักษรจะเป็นสีแดงและมีเส้นใต้สีเหลือง เพราะยังไม่มีพื้นหลังแบบ Material มารองรับ เราจะแก้ในขั้นที่ 3

**ลองดู:** เปลี่ยนข้อความเป็นชื่อตัวเองแล้วกดบันทึก จะเห็นว่าหน้าจอ **ไม่เปลี่ยน** ต้องกด `R` (Hot Restart) ถึงจะเปลี่ยน เพราะ Hot Reload ไม่รัน `main()` ใหม่ ขั้นต่อไปจะแก้ปัญหานี้

---

## ขั้นที่ 2: สร้าง Widget ของตัวเอง

ย้ายหน้าจอออกจาก `main()` ไปไว้ใน class ของเราเอง ชื่อ `MyApp`

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Center(
        child: Text('Hello World'),
      ),
    );
  }
}
```

**อธิบาย**

- `StatelessWidget` คือ Widget ที่ข้อมูลไม่เปลี่ยนระหว่างใช้งาน
- ทุก Widget ต้องมีเมธอด `build()` ที่คืนค่าเป็น Widget ว่าจะแสดงอะไร
- `const MyApp({super.key});` คือ constructor เขียนแบบนี้ไว้ทุกครั้ง
- `const` บอก Flutter ว่าค่านี้ไม่เปลี่ยน ช่วยให้แอปทำงานเร็วขึ้น

**ลองดู:** เปลี่ยนข้อความแล้วกดบันทึก ครั้งนี้หน้าจอเปลี่ยนทันทีด้วย Hot Reload เพราะ Flutter เรียก `build()` ใหม่ให้

**แนวคิดสำคัญ: ทุกอย่างคือ Widget ซ้อนกันเป็นต้นไม้ (Widget tree)**

```text
MyApp
└── MaterialApp
    └── Center
        └── Text('Hello World')
```

---

## ขั้นที่ 3: โครงหน้าจอด้วย Scaffold และ AppBar

`Scaffold` คือโครงหน้าจอมาตรฐาน มีช่องให้ใส่ `appBar` (แถบด้านบน) และ `body` (เนื้อหา)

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
        body: const Center(
          child: Text('Hello World'),
        ),
      ),
    );
  }
}
```

**อธิบาย**

- ตัวอักษรสีแดงหายไปแล้ว เพราะ `Scaffold` มีพื้นหลังแบบ Material ให้
- `debugShowCheckedModeBanner: false` ซ่อนป้าย DEBUG มุมขวาบน
- `theme: ThemeData(colorSchemeSeed: Colors.blue)` ตั้งสีหลักของทั้งแอปจากสีเดียว
- `centerTitle: true` จัดชื่อไว้กลาง AppBar
- `backgroundColor` / `foregroundColor` คือสีพื้นหลัง / สีตัวอักษรและไอคอนของ AppBar

**ทำไม `MaterialApp` ไม่มี `const` แล้ว?** เพราะ `ThemeData(...)` สร้างตอนแอปรัน จึงเป็น const ไม่ได้ เราย้าย `const` ไปไว้ที่ Widget ลูกที่เป็น const ได้แทน (`const Text`, `const Center`) ถ้าใส่ `const` ผิดที่ VS Code จะขีดเส้นแดงเตือน

**ลองดู:** เปลี่ยน `Colors.blue` เป็น `Colors.green`, `Colors.purple` หรือ `Colors.orange`

---

## ขั้นที่ 4: ตกแต่งข้อความด้วย TextStyle

แก้เฉพาะส่วน `body` ให้ข้อความใหญ่ขึ้นและเป็นตัวหนา

```dart
        body: const Center(
          child: Text(
            'สมชาย ใจดี',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
```

**Property ที่ใช้บ่อยใน `TextStyle`**

| Property | ตัวอย่างค่า | ความหมาย |
| --- | --- | --- |
| `fontSize` | `16`, `28` | ขนาดตัวอักษร |
| `fontWeight` | `FontWeight.bold`, `FontWeight.w300` | ความหนา |
| `color` | `Colors.red`, `Color(0xFF2196F3)` | สี |
| `fontStyle` | `FontStyle.italic` | ตัวเอียง |
| `decoration` | `TextDecoration.underline` | ขีดเส้นใต้ |
| `letterSpacing` | `2` | ระยะห่างตัวอักษร |

**Property ของ `Text` เอง**

| Property | ตัวอย่างค่า | ความหมาย |
| --- | --- | --- |
| `textAlign` | `TextAlign.center` | จัดข้อความ ซ้าย กลาง ขวา |
| `maxLines` | `2` | จำนวนบรรทัดสูงสุด |
| `overflow` | `TextOverflow.ellipsis` | ข้อความยาวเกินให้แสดง `...` |

**ลองดู:** เปลี่ยนชื่อเป็นชื่อตัวเอง แล้วลองใช้ `fontStyle` และ `letterSpacing`

---

## ขั้นที่ 5: หน้าโปรไฟล์ (มินิโปรเจกต์สัปดาห์ที่ 1)

ถ้าต้องการแสดงหลาย Widget เรียงจากบนลงล่าง ให้ใช้ `Column` ซึ่งรับลูกหลายตัวผ่าน `children` (เป็น List)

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
        body: const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'สมชาย ใจดี',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'นักศึกษาชั้นปีที่ 2 สาขาวิทยาการคอมพิวเตอร์',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 24),
              Text(
                'งานอดิเรก',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• เล่นฟุตบอล', style: TextStyle(fontSize: 16)),
              Text('• ถ่ายรูป', style: TextStyle(fontSize: 16)),
              Text('• เขียนโปรแกรม', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
```

**อธิบาย**

- `Padding` เว้นระยะขอบรอบเนื้อหา `EdgeInsets.all(24)` คือเว้น 24 ทุกด้าน
- `Column` เรียงลูกจากบนลงล่าง
- `crossAxisAlignment: CrossAxisAlignment.start` จัดลูกชิดซ้าย (ค่าเริ่มต้นคือกึ่งกลาง)
- `SizedBox(height: 24)` คือกล่องว่างไว้เว้นระยะห่างระหว่าง Widget
- `const` ตัวเดียวที่ `Padding` ครอบคลุมลูกทั้งหมด จึงไม่ต้องใส่ `const` ซ้ำข้างใน

**Widget tree ของหน้านี้**

```text
Scaffold
├── AppBar
│   └── Text('โปรไฟล์ของฉัน')
└── Padding
    └── Column
        ├── Text (ชื่อ)
        ├── SizedBox
        ├── Text (ชั้นปี)
        ├── SizedBox
        ├── Text ('งานอดิเรก')
        ├── SizedBox
        └── Text × 3 (งานอดิเรก)
```

**ลองดู:** เปลี่ยน `CrossAxisAlignment.start` เป็น `.center` และ `.end` แล้วดูความแตกต่าง

---

## แบบฝึกหัดสัปดาห์ที่ 1

- [ ] เปลี่ยนข้อมูลทั้งหมดในหน้าโปรไฟล์เป็นของตัวเอง
- [ ] เปลี่ยนสีธีมและสี AppBar เป็นสีที่ชอบ
- [ ] เพิ่มหัวข้อ "อาหารที่ชอบ" พร้อมรายการ 3 อย่าง ใต้หัวข้องานอดิเรก
- [ ] เพิ่มคำคมประจำตัว 1 บรรทัด ใช้ตัวเอียงสีเทา และจัดกึ่งกลาง

**คำถามทบทวน**

1. ทำไมขั้นที่ 1 กดบันทึกแล้วหน้าจอไม่เปลี่ยน แต่ขั้นที่ 2 เปลี่ยน
2. `Column` กับ `Center` ต่างกันอย่างไร (ดูจากจำนวนลูกที่รับได้)
3. ถ้าลบ `Scaffold` ออก หน้าจอจะเป็นอย่างไร

สัปดาห์หน้าเราจะต่อยอดหน้าโปรไฟล์นี้ → [สัปดาห์ที่ 2](week-02.md)
