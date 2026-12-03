# สัปดาห์ที่ 1: รู้จัก Flutter และสร้างหน้าแรก

**เป้าหมาย:** จบสัปดาห์นี้ ผู้เรียนจะมี **หน้าโปรไฟล์ของตัวเอง 1 หน้า** ที่มี AppBar ชื่อ ข้อมูลส่วนตัว และงานอดิเรก

| ขั้น | หัวข้อ                     | สิ่งที่ได้เรียน                          |
| ---- | -------------------------- | ---------------------------------------- |
| 1    | Hello World                | `main()`, `runApp()`, `MaterialApp`      |
| 2    | สร้าง Widget ของตัวเอง     | `StatelessWidget`, `build()`, Hot Reload |
| 3    | โครงหน้าจอ                 | `Scaffold`, `AppBar`, `ThemeData`        |
| 4    | ตกแต่งข้อความ              | `Text`, `TextStyle`                      |
| 5    | หน้าโปรไฟล์ (มินิโปรเจกต์) | `Column`, `SizedBox`, `Padding`          |

---

## ขั้นที่ 1: Hello World

**สร้างโปรเจกต์ด้วย VS Code**

1. เปิด VS Code
2. ติดตั้ง extension **Flutter** (ไปที่แถบ Extensions `Ctrl + Shift + X` ค้นหา `Flutter` แล้วกด Install ระบบจะติดตั้ง extension **Dart** ให้ด้วย)
3. กด `Ctrl + Shift + P` พิมพ์ `Flutter: New Project` แล้วเลือก **Empty Application**
4. เลือกโฟลเดอร์ที่ต้องการเก็บโปรเจกต์
5. ตั้งชื่อโปรเจกต์ `myapp` (ใช้ตัวพิมพ์เล็กและ `_` เท่านั้น ห้ามเว้นวรรคหรือขึ้นต้นด้วยตัวเลข) แล้วกด Enter

VS Code จะสร้างโปรเจกต์และเปิดไฟล์ `lib/main.dart` ให้ ซึ่งมีโค้ดนี้อยู่แล้ว

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
```

**รันแอป**

เปิดเทอร์มินัล (`` Ctrl + ` ``) แล้วพิมพ์

```bash
flutter run
```

Flutter จะถามว่าจะรันบนอุปกรณ์ไหน ให้พิมพ์หมายเลขของ **Chrome** (เช่น `2`) แล้วกด Enter รอสักครู่จะมีหน้าต่าง Chrome เปิดขึ้นมาพร้อมข้อความ `Hello World!` กลางจอ

```text
[1]: Windows (windows)
[2]: Chrome (chrome)
[3]: Edge (edge)
Please choose one (or "q" to quit): 2
```

> รายการอุปกรณ์ในเครื่องแต่ละคนอาจไม่เหมือนกัน ให้ดูหมายเลขที่อยู่หน้า **Chrome**

**อธิบาย**

- `import ...` นำชุด Widget แบบ Material Design เข้ามาใช้
- `main()` คือจุดเริ่มต้นของทุกโปรแกรม Dart
- `runApp()` รับ Widget ตัวบนสุดมาวาดลงบนจอ
- `MaterialApp` คือโครงของแอป `home` คือหน้าแรกที่จะแสดง
- `Scaffold` คือโครงหน้าจอ มีพื้นหลังแบบ Material ให้ `body` คือเนื้อหาของหน้า
- `Center` จัดลูก (`child`) ไว้กึ่งกลางจอ
- `Text` แสดงข้อความ

**ลองดู:** เปลี่ยน `'Hello World!'` เป็นชื่อตัวเอง กดบันทึก แล้วกด `r` ในเทอร์มินัล (Hot Reload) หน้าจอจะเปลี่ยนทันทีโดยไม่ต้องรันใหม่

> ถ้ารันแอปด้วย `F5` (Run > Start Debugging) แทน `flutter run` แค่กด `Ctrl + S` บันทึกไฟล์ VS Code จะสั่ง Hot Reload ให้อัตโนมัติ

**เปรียบเทียบ ก่อน - หลัง (ลองดู)**

| จุดที่เปลี่ยน | ก่อน                   | หลัง                    |
| ------------- | ---------------------- | ----------------------- |
| ข้อความ       | `Text('Hello World!')` | `Text('ชื่อของตัวเอง')` |

ก่อน

```dart
      home: Scaffold(body: Center(child: Text('Hello World!'))),
```

หลัง

```dart
      home: Scaffold(body: Center(child: Text('สมชาย ใจดี'))), // ← เปลี่ยนข้อความ
```

> ลองเสร็จแล้วให้เปลี่ยนกลับเป็น `'Hello World!'` ก่อนไปขั้นที่ 2

---

## ขั้นที่ 2: สร้าง Widget ของตัวเอง

โค้ดในขั้นที่ 1 มี Widget ที่เราสร้างเองชื่อ `MainApp` อยู่แล้ว ขั้นนี้ให้เปลี่ยนชื่อเป็น `MyApp` เพื่อให้ตรงกับเอกสารสัปดาห์ต่อ ๆ ไป

**โค้ดฉบับเต็มของ `lib/main.dart`**

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน | ก่อน (ขั้นที่ 1)                          | หลัง (ขั้นที่ 2)                      |
| ------------- | ----------------------------------------- | ------------------------------------- |
| ใน `main()`   | `runApp(const MainApp());`                | `runApp(const MyApp());`              |
| ชื่อ class    | `class MainApp extends StatelessWidget`   | `class MyApp extends StatelessWidget` |
| constructor   | `const MainApp({super.key});`             | `const MyApp({super.key});`           |
| การจัดบรรทัด  | `Scaffold(body: Center(...))` บรรทัดเดียว | แยก 1 Widget ต่อบรรทัด                |
| ผลบนหน้าจอ    | `Hello World!` กลางจอ                     | เหมือนเดิมทุกอย่าง                    |

ก่อน

```dart
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
```

หลัง

```dart
void main() {
  runApp(const MyApp()); // ← เปลี่ยนชื่อ
}

class MyApp extends StatelessWidget { // ← เปลี่ยนชื่อ
  const MyApp({super.key}); // ← เปลี่ยนชื่อ

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold( // ← จัดบรรทัดใหม่
        body: Center(
          child: Text('Hello World!'),
        ),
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

**ทำไม Hot Reload ถึงทำงาน?** เพราะหน้าจออยู่ในเมธอด `build()` เมื่อกด `r` Flutter จะเรียก `build()` ใหม่ให้ แต่จะ **ไม่** รัน `main()` ใหม่ ถ้าแก้โค้ดใน `main()` ต้องกด `R` (Hot Restart)

**ลองดู:** ลองเขียนหน้าจอไว้ใน `main()` ตรง ๆ แบบนี้ แล้วเปลี่ยนข้อความและกด `r` จะเห็นว่าหน้าจอ **ไม่เปลี่ยน** ต้องกด `R` ถึงจะเปลี่ยน (ลองเสร็จแล้วให้กลับไปใช้โค้ดด้านบน)

```dart
void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    ),
  );
}
```

**แนวคิดสำคัญ: ทุกอย่างคือ Widget ซ้อนกันเป็นต้นไม้ (Widget tree)**

```text
MyApp
└── MaterialApp
    └── Scaffold
        └── Center
            └── Text('Hello World!')
```

---

## ขั้นที่ 3: โครงหน้าจอด้วย Scaffold และ AppBar

`Scaffold` คือโครงหน้าจอมาตรฐาน นอกจาก `body` (เนื้อหา) แล้วยังมีช่องให้ใส่ `appBar` (แถบด้านบน)

ต่อจากโค้ดขั้นที่ 2 ให้แก้เฉพาะเมธอด `build()` (ส่วนที่เพิ่มใหม่มีคอมเมนต์กำกับไว้)

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ===== ส่วนที่เพิ่มใหม่ =====
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      // ==========================
      home: Scaffold(
        // ===== ส่วนที่เพิ่มใหม่ =====
        appBar: AppBar(
          title: const Text('โปรไฟล์ของฉัน'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        // ==========================
        body: const Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน             | ก่อน (ขั้นที่ 2)            | หลัง (ขั้นที่ 3)                                  |
| ------------------------- | --------------------------- | ------------------------------------------------- |
| `const` ของ `MaterialApp` | `return const MaterialApp(` | `return MaterialApp(` (เอา `const` ออก)           |
| ป้าย DEBUG                | มีป้าย DEBUG มุมขวาบน       | `debugShowCheckedModeBanner: false,` (ซ่อนป้าย)   |
| สีธีม                     | ค่าเริ่มต้นของ Flutter      | `theme: ThemeData(colorSchemeSeed: Colors.blue),` |
| แถบด้านบน                 | ไม่มี                       | `appBar: AppBar(...)` ชื่อ "โปรไฟล์ของฉัน"        |
| `body`                    | `body: Center(`             | `body: const Center(` (ย้าย `const` มาไว้ตรงนี้)  |
| ข้อความ                   | `Hello World!`              | เหมือนเดิม                                        |

ก่อน

```dart
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
```

หลัง

```dart
    return MaterialApp( // ← เอา const ออก
      debugShowCheckedModeBanner: false, // ← เพิ่ม
      theme: ThemeData(colorSchemeSeed: Colors.blue), // ← เพิ่ม
      home: Scaffold(
        appBar: AppBar( // ← เพิ่ม
          title: const Text('โปรไฟล์ของฉัน'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center( // ← ย้าย const มาไว้ตรงนี้
          child: Text('Hello World!'),
        ),
      ),
    );
```

**อธิบาย**

- `debugShowCheckedModeBanner: false` ซ่อนป้าย DEBUG มุมขวาบน
- `theme: ThemeData(colorSchemeSeed: Colors.blue)` ตั้งสีหลักของทั้งแอปจากสีเดียว
- `centerTitle: true` จัดชื่อไว้กลาง AppBar
- `backgroundColor` / `foregroundColor` คือสีพื้นหลัง / สีตัวอักษรและไอคอนของ AppBar

**ทำไม `MaterialApp` ไม่มี `const` แล้ว?** เพราะ `ThemeData(...)` สร้างตอนแอปรัน จึงเป็น const ไม่ได้ เราย้าย `const` ไปไว้ที่ Widget ลูกที่เป็น const ได้แทน (`const Text`, `const Center`) ถ้าใส่ `const` ผิดที่ VS Code จะขีดเส้นแดงเตือน

**ลองดู:** เปลี่ยน `Colors.blue` เป็น `Colors.green`, `Colors.purple` หรือ `Colors.orange`

---

## ขั้นที่ 4: ตกแต่งข้อความด้วย TextStyle

ต่อจากโค้ดขั้นที่ 3 ให้แก้เฉพาะส่วน `body` เปลี่ยนข้อความเป็นชื่อ และทำให้ตัวใหญ่ขึ้น เป็นตัวหนา (ส่วนที่เพิ่มใหม่มีคอมเมนต์กำกับไว้)

**โค้ดฉบับเต็มของ `lib/main.dart`**

```dart
import 'package:material_ui/material_ui.dart';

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
          child: Text(
            'สมชาย ใจดี',
            // ===== ส่วนที่เพิ่มใหม่ =====
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
            // ==========================
          ),
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน                    | ก่อน (ขั้นที่ 3) | หลัง (ขั้นที่ 4)                                       |
| -------------------------------- | ---------------- | ------------------------------------------------------ |
| ข้อความ                          | `'Hello World!'` | `'สมชาย ใจดี'`                                         |
| ขนาดตัวอักษร                     | ขนาดปกติ         | `fontSize: 28`                                         |
| ความหนา                          | ปกติ             | `fontWeight: FontWeight.bold`                          |
| สีตัวอักษร                       | สีดำ             | `color: Colors.blue`                                   |
| `const` ของ `TextStyle`          | —                | ไม่ต้องใส่ เพราะ `const Center` ด้านนอกครอบคลุมให้แล้ว |
| `MaterialApp`, `theme`, `appBar` | มีครบ            | เหมือนเดิม                                             |

ก่อน

```dart
        body: const Center(
          child: Text('Hello World!'),
        ),
```

หลัง

```dart
        body: const Center(
          child: Text(
            'สมชาย ใจดี', // ← เปลี่ยนข้อความ และใส่ comma ต่อท้าย
            style: TextStyle( // ← เพิ่ม
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
```

**Property ที่ใช้บ่อยใน `TextStyle`**

| Property        | ตัวอย่างค่า                          | ความหมาย         |
| --------------- | ------------------------------------ | ---------------- |
| `fontSize`      | `16`, `28`                           | ขนาดตัวอักษร     |
| `fontWeight`    | `FontWeight.bold`, `FontWeight.w300` | ความหนา          |
| `color`         | `Colors.red`, `Color(0xFF2196F3)`    | สี               |
| `fontStyle`     | `FontStyle.italic`                   | ตัวเอียง         |
| `decoration`    | `TextDecoration.underline`           | ขีดเส้นใต้       |
| `letterSpacing` | `2`                                  | ระยะห่างตัวอักษร |

**Property ของ `Text` เอง**

| Property    | ตัวอย่างค่า             | ความหมาย                    |
| ----------- | ----------------------- | --------------------------- |
| `textAlign` | `TextAlign.center`      | จัดข้อความ ซ้าย กลาง ขวา    |
| `maxLines`  | `2`                     | จำนวนบรรทัดสูงสุด           |
| `overflow`  | `TextOverflow.ellipsis` | ข้อความยาวเกินให้แสดง `...` |

**ลองดู:** เปลี่ยนชื่อเป็นชื่อตัวเอง แล้วลองใช้ `fontStyle` และ `letterSpacing`

---

## ขั้นที่ 5: หน้าโปรไฟล์ (มินิโปรเจกต์สัปดาห์ที่ 1)

ถ้าต้องการแสดงหลาย Widget เรียงจากบนลงล่าง ให้ใช้ `Column` ซึ่งรับลูกหลายตัวผ่าน `children` (เป็น List)

ต่อจากโค้ดขั้นที่ 4 ให้แก้เฉพาะส่วน `body` เปลี่ยน `Center` เป็น `Padding` + `Column` แล้วย้าย `Text` ชื่อเดิมไปเป็นลูกตัวแรกของ `Column` (ส่วนที่เพิ่มใหม่มีคอมเมนต์กำกับไว้)

**โค้ดฉบับเต็มของ `lib/main.dart`**

```dart
import 'package:material_ui/material_ui.dart';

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
        // ===== ส่วนที่เพิ่มใหม่: Padding + Column แทน Center =====
        body: const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==========================
              // Text ชื่อเดิมจากขั้นที่ 4
              Text(
                'สมชาย ใจดี',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              // ===== ส่วนที่เพิ่มใหม่ =====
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
              // ==========================
            ],
          ),
        ),
      ),
    );
  }
}
```

**เปรียบเทียบ ก่อน - หลัง**

| จุดที่เปลี่ยน                    | ก่อน (ขั้นที่ 4)           | หลัง (ขั้นที่ 5)                                            |
| -------------------------------- | -------------------------- | ----------------------------------------------------------- |
| Widget ใน `body`                 | `const Center(child: ...)` | `const Padding(child: Column(children: [...]))`             |
| ตำแหน่งเนื้อหา                   | กึ่งกลางจอ                 | ชิดซ้ายบน เว้นขอบ 24 (`EdgeInsets.all(24)`)                 |
| จำนวนลูก                         | 1 ตัว (`child`)            | หลายตัว (`children`)                                        |
| `Text` ชื่อ                      | ลูกของ `Center`            | ลูกตัวแรกของ `Column` (โค้ดเหมือนเดิม)                      |
| เนื้อหาใหม่                      | ไม่มี                      | ชั้นปี, หัวข้องานอดิเรก, งานอดิเรก 3 อย่าง, `SizedBox` คั่น |
| `const`                          | อยู่ที่ `Center`           | ย้ายมาอยู่ที่ `Padding`                                     |
| `MaterialApp`, `theme`, `appBar` | มีครบ                      | เหมือนเดิม                                                  |

ก่อน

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

หลัง

```dart
        body: const Padding( // ← เปลี่ยน Center เป็น Padding
          padding: EdgeInsets.all(24), // ← เพิ่ม
          child: Column( // ← เพิ่ม
            crossAxisAlignment: CrossAxisAlignment.start, // ← เพิ่ม
            children: [
              Text( // ← Text ชื่อเดิม ย้ายมาไว้ใน children
                'สมชาย ใจดี',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 4), // ← เพิ่มตั้งแต่บรรทัดนี้ลงไป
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

ทุกข้อให้แก้ต่อจาก **โค้ดฉบับเต็มของขั้นที่ 5** ในไฟล์ `lib/main.dart` เดิม

- [ ] **ข้อมูลของตัวเอง:** เปลี่ยน `'สมชาย ใจดี'`, ชั้นปี/สาขา และงานอดิเรกทั้ง 3 อย่างเป็นของตัวเอง
- [ ] **สีที่ชอบ:** เปลี่ยน `Colors.blue` ให้เป็นสีที่ชอบ ซึ่งมีอยู่ 3 จุด คือ `ThemeData(colorSchemeSeed: ...)`, `backgroundColor` ของ `AppBar` และ `color` ของชื่อ
- [ ] **อาหารที่ชอบ:** เพิ่มหัวข้อ "อาหารที่ชอบ" พร้อมรายการ 3 อย่าง ต่อท้ายใน `children` ของ `Column` (หลัง `Text('• เขียนโปรแกรม')`) ให้หน้าตาเหมือนหัวข้องานอดิเรก คือมี `SizedBox(height: 24)` คั่นก่อนหัวข้อ และ `SizedBox(height: 8)` คั่นก่อนรายการ
- [ ] **คำคมประจำตัว:** เพิ่มคำคม 1 บรรทัดไว้ท้ายสุดของ `Column` ใช้ตัวเอียง (`fontStyle`) สีเทา และจัดกึ่งกลาง

> **คำใบ้ข้อคำคม:** `Column` ของเราตั้ง `crossAxisAlignment: CrossAxisAlignment.start` ไว้ ลูกทุกตัวจึงชิดซ้าย ถ้าอยากให้คำคมอยู่กลางเพียงบรรทัดเดียว ให้ครอบ `Text` ด้วย `Center(child: ...)` ไม่ต้องใส่ `const` เพราะ `const Padding` ด้านนอกครอบคลุมให้แล้ว

**Widget tree ที่ควรได้เมื่อทำครบ**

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
        ├── Text × 3 (งานอดิเรก)
        ├── SizedBox                ← เพิ่มใหม่
        ├── Text ('อาหารที่ชอบ')     ← เพิ่มใหม่
        ├── SizedBox                ← เพิ่มใหม่
        ├── Text × 3 (อาหาร)        ← เพิ่มใหม่
        ├── SizedBox                ← เพิ่มใหม่
        └── Center                  ← เพิ่มใหม่
            └── Text (คำคม)
```

**คำถามทบทวน**

1. ทำไมแก้โค้ดใน `build()` แล้วกด `r` หน้าจอเปลี่ยน แต่แก้โค้ดใน `main()` ต้องกด `R`
2. ขั้นที่ 4 ใช้ `Center` แต่ขั้นที่ 5 เปลี่ยนเป็น `Column` เพราะอะไร (ดูจากจำนวนลูกที่รับได้: `child` กับ `children`)
3. ถ้าลบ `Scaffold` ออก หน้าจอจะเป็นอย่างไร
4. ทำไมในขั้นที่ 5 ใส่ `const` แค่ที่ `Padding` ตัวเดียว แต่ `MaterialApp` ใส่ไม่ได้

สัปดาห์หน้าเราจะต่อยอดหน้าโปรไฟล์นี้ → [สัปดาห์ที่ 2](week02.md)
