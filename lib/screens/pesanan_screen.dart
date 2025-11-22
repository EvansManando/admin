import 'package:flutter/material.dart';
import '../screens/admin_layout.dart';

const String orderRoute = '/pesanan';

class PesananScreen extends StatefulWidget {
  const PesananScreen({super.key});

  @override
  State<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends State<PesananScreen> {
  final List<Map<String, dynamic>> newOrders = [
    {'id': '045', 'status': 'baru'},
    {'id': '046', 'status': 'baru'},
  ];

  final List<Map<String, dynamic>> inProgressOrders = [
    {
      'id': '044',
      'status': 'proses',
      'items': [
        {'name': 'Bubur Ketan Hitam', 'price': 20000},
        {'name': 'Bubur Polos', 'price': 10000},
      ],
      'customer': 'Agus',
      'table': '01',
    }
  ];

  final List<Map<String, dynamic>> finishedOrders = [];

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      activeRoute: orderRoute,
      title: 'Pesanan',
      content: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderColumn('Pesanan Baru', Colors.tealAccent.shade700, newOrders),
            const SizedBox(width: 16),
            _buildOrderColumn('Dalam Proses', Colors.cyan.shade700, inProgressOrders),
            const SizedBox(width: 16),
            _buildOrderColumn('Selesai', Colors.grey.shade400, finishedOrders),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderColumn(
      String title, Color indicatorColor, List<Map<String, dynamic>> orders) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 6, backgroundColor: indicatorColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: ListTile(
                      title: Text(
                        'Order - ${order['id']}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: ElevatedButton(
                        onPressed: () => _showOrderDetail(order),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade200,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text('Lihat Detail'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOrderDetail(Map<String, dynamic> order) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Container(
            width: 350,
            constraints: const BoxConstraints(maxHeight: 500),
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView( // ✅ biar bisa discroll
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Order - ${order['id']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),

                  // Daftar item pesanan
                  if (order['items'] != null)
                    ...order['items'].map<Widget>((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item['name'],
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('Rp ${item['price']}'),
                          ],
                        ),
                      );
                    }).toList(),

                  const SizedBox(height: 10),

                  // Nama dan meja
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Nama: ${order['customer'] ?? '-'}'),
                      Text('Nomor Meja: ${order['table'] ?? '-'}'),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Tombol Pesanan Siap
                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Pesanan Siap')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      child: const Text('Pesanan Siap'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
