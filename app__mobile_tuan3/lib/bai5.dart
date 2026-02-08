import 'package:flutter/material.dart';

class GioiThieuNganhScreen extends StatelessWidget {
  const GioiThieuNganhScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Khoa Công nghệ Thông tin - HUIT"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [

            // ===== Ngành CNTT =====
            NganhCard(
              icon: Icons.computer,
              title: "Công nghệ Thông tin (CNTT)",
              description:
                  "Ngành Công nghệ Thông tin đào tạo kiến thức về lập trình, "
                  "phát triển phần mềm, hệ thống thông tin và công nghệ hiện đại.",
              jobs:
                  "Cơ hội nghề nghiệp: Lập trình viên, Kỹ sư phần mềm, "
                  "Phát triển Web/Mobile, Quản trị hệ thống.",
            ),

            SizedBox(height: 16),

            // ===== Ngành ATTT =====
            NganhCard(
              icon: Icons.security,
              title: "An toàn Thông tin (ATTT)",
              description:
                  "Ngành An toàn Thông tin đào tạo chuyên sâu về bảo mật, "
                  "an ninh mạng, phòng chống tấn công và bảo vệ dữ liệu.",
              jobs:
                  "Cơ hội nghề nghiệp: Chuyên gia bảo mật, Pentester, "
                  "Quản trị an ninh mạng, Phân tích an toàn hệ thống.",
            ),
          ],
        ),
      ),
    );
  }
}

class NganhCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String jobs;

  const NganhCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.jobs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.blue,
                  child: Icon(icon, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              jobs,
              style: const TextStyle(
                fontSize: 15,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}