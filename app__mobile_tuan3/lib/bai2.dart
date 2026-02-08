import 'package:flutter/material.dart';

class DeTaiScreen extends StatelessWidget {
  const DeTaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Thông tin đề tài đồ án"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _InfoRow(
                  icon: Icons.confirmation_number,
                  label: "Mã đề tài",
                  value: "DT01",
                ),
                Divider(),

                _InfoRow(
                  icon: Icons.topic,
                  label: "Tên đề tài",
                  value: "Ứng dụng đặt lịch khám bệnh thông minh",
                ),
                Divider(),

                _InfoRow(
                  icon: Icons.group,
                  label: "Số SV tối đa",
                  value: "4",
                ),
                Divider(),

                _InfoRow(
                  icon: Icons.school,
                  label: "Chuyên ngành",
                  value: "Công nghệ phần mềm",
                ),
                Divider(),

                _InfoRow(
                  icon: Icons.person,
                  label: "GV hướng dẫn",
                  value: "Đỗ Gia Bảo",
                ),
                SizedBox(height: 16),

                SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: "$label: ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }
}