import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // บอกให้ Flutter รันวิดเจ็ต MyApp ของเรา
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // ใช้ const หาก home เป็น const
      debugShowCheckedModeBanner: false, // ทางเลือก: ซ่อน debug banner
      home: MyHomePage(), // ใช้ const หาก MyHomePage สามารถเป็น const ได้
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // หมายเหตุ: Scaffold อาจจะไม่ใช่ const หาก body/children ของมันไม่ใช่ const ทั้งหมด
    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.center,
          child: Text(
            'RESUME',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color.fromARGB(255, 255, 255, 255),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: const Color.fromARGB(255,244,143,177,), // ทางเลือก: ตั้งค่าสี
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 40), // ขยับภาพขึ้น
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.center, // จัดให้อยู่กลางแนวนอน
            children: [
              Image.asset(
                'assets/image/Me.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20), // เว้นระยะห่าง

              Center(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.pink[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'ชื่อ: นางสาวพรรณปพร  ยอดสนิท\n'
                    'ภูมิลำเนา: จังหวัดอุทัยธานี\n'
                    'งานอดิเรก: เล่นเกม อ่านนิยาย\n'
                    'ประวัติการศึกษา:\n'
                    '       ระดับประฐมศึกษา: โรงเรียนบ้านสมอทอง\n'
                    '        ปีที่จบ: 2559\n'
                    '       ระดับมัธยมต้น: โรงเรียนห้วยคตพิทยาคม\n'
                    '         ปีที่จบ: 2562\n'
                    '       ระดับมัธยมปลาย: โรงเรียนห้วยคตพิทยาคม\n'
                    '          ปีที่จบ: 2565\n',
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
