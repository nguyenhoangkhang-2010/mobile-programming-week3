import 'package:flutter/material.dart';

class NhomScreen extends StatelessWidget {
  const NhomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Thông tin nhóm"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ===== Thông tin nhóm =====
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Thông tin nhóm",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(),
                    _InfoRow(
                      icon: Icons.group,
                      label: "Mã nhóm",
                      value: "N06",
                    ),
                    _InfoRow(
                      icon: Icons.badge,
                      label: "Tên nhóm",
                      value: "Nhóm Phát triển App",
                    ),
                    _InfoRow(
                      icon: Icons.people,
                      label: "Số lượng thành viên",
                      value: "4",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Thành viên",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Divider(),

                    MemberTile(
                      maSV: "SV001",
                      tenSV: "Nguyễn Thị Yến Nhi",
                      vaiTro: "Nhóm trưởng",
                      isLeader: true,
                    ),

                    MemberTile(
                      maSV: "SV002",
                      tenSV: "Lê Hữu Thanh Vy",
                      vaiTro: "Thành viên",
                    ),

                    MemberTile(
                      maSV: "SV003",
                      tenSV: "Trịnh Hoàng Thành Trung",
                      vaiTro: "Thành viên",
                    ),

                    MemberTile(
                      maSV: "SV004", 
                      tenSV: "Nguyễn Hoàng Khang", 
                      vaiTro: "Thành viên"
                    )
                  ],
                ),
              ),
            ),
          ],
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Text(
            "$label: ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class MemberTile extends StatelessWidget {
  final String maSV;
  final String tenSV;
  final String vaiTro;
  final bool isLeader;

  const MemberTile({
    super.key,
    required this.maSV,
    required this.tenSV,
    required this.vaiTro,
    this.isLeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isLeader ? Colors.orange : Colors.blue,
        child: const Icon(Icons.person, color: Colors.white),
      ),
      title: Text("$tenSV ($maSV)"),
      subtitle: Text(vaiTro),
      trailing: isLeader
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Leader",
                style: TextStyle(color: Colors.white),
              ),
            )
          : null,
    );
  }
}
