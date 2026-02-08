import 'package:flutter/material.dart';

class TeacherScreen extends StatelessWidget {
  const TeacherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin giảng viên"),
        leading: const Icon(Icons.home),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/images/giangvien.png"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Giảng viên Trần Thị A",
              style: TextStyle(fontSize: 22, color: Colors.purple, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            infoText("Khoa: Công nghệ Thông tin"),
            infoText("Học hàm: Thạc sĩ"),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                "Chuyên ngành: CNPM",
                style: TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                "Giảng dạy: Nhập môn lập trình, Lập trình Windows, Lập trình Web",
                style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),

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
