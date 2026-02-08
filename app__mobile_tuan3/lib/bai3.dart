import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Thông tin sản phẩm"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== 3 hình ảnh =====
                SizedBox(
                  height: 160,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _productImage('assets/images/product1.png'),
                      _productImage('assets/images/product2.png'),
                      _productImage('assets/images/product3.png'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                const Divider(),

                // ===== Thông tin sản phẩm =====
                const _InfoRow(
                  icon: Icons.qr_code,
                  label: "Mã sản phẩm",
                  value: "SP001",
                ),
                const Divider(),

                const _InfoRow(
                  icon: Icons.shopping_bag,
                  label: "Tên sản phẩm",
                  value: "Tai nghe Bluetooth",
                ),
                const Divider(),

                const _InfoRow(
                  icon: Icons.factory,
                  label: "Nhà sản xuất",
                  value: "Apple",
                ),
                const Divider(),

                const _InfoRow(
                  icon: Icons.attach_money,
                  label: "Giá bán",
                  value: "4.200.000 VNĐ",
                  valueColor: Colors.red,
                ),
                const SizedBox(height: 16),

                const Text(
                  "Mô tả sản phẩm",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Tai nghe Bluetooth chất lượng cao, âm thanh rõ nét, "
                  "pin sử dụng lâu dài, phù hợp cho học tập và giải trí.",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _productImage(String path) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(path),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 12),
        Text(
          "$label: ",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: valueColor,
            ),
          ),
        ),
      ],
    );
  }
}
