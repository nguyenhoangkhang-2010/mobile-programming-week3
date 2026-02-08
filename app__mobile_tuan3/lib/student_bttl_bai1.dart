import 'package:flutter/material.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin sinh viên"),
        leading: const Icon(Icons.home),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Center(
              child: ClipOval(
                child: Image.asset(
                  'assets/images/sinhvien.png',
                  width: 160,
                  height: 160,
                  fit: BoxFit.cover,
                  alignment: Alignment(0, -1.2),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Họ và tên: Nguyễn Văn A",
              style: TextStyle(fontSize: 22, color: Colors.purple, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            infoText("MSSV: 2001221234"),
            infoText("Lớp: 13DHTH02"),
            infoText("Khóa: 13 Đại học"),
            infoText("Ngành: Công nghệ thông tin"),
            infoText("Trường: Đại học Công Thương TP.HCM"),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Trở về"),
            )
          ],
        ),
      ),
    );
  }

  static Widget infoText(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.bold),
      ),
    );
  }
}