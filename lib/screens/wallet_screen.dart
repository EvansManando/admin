import 'package:flutter/material.dart';
import '../screens/admin_layout.dart';

const String walletRoute = '/wallet';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double saldo = 1380000;
  double totalPenarikan = 540000;

  final List<Map<String, dynamic>> transaksi = [
    {
      'title': 'Penjualan Bubur Ayam Spesial',
      'date': '07 Nov 2025',
      'amount': 20000,
      'isIncome': true,
    },
    {
      'title': 'Penarikan ke Bank BCA',
      'date': '06 Nov 2025',
      'amount': 100000,
      'isIncome': false,
    },
    {
      'title': 'Penjualan Bubur Kacang Hijau',
      'date': '05 Nov 2025',
      'amount': 15000,
      'isIncome': true,
    },
  ];

  void _tambahSaldo(double nominal) {
    setState(() {
      saldo += nominal;
      transaksi.insert(0, {
        'title': 'Tambah Saldo Manual',
        'date': _formatTanggalSekarang(),
        'amount': nominal,
        'isIncome': true,
      });
    });
  }

  void _tarikSaldo(double nominal) {
    if (nominal > saldo) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Saldo tidak mencukupi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    setState(() {
      saldo -= nominal;
      totalPenarikan += nominal;
      transaksi.insert(0, {
        'title': 'Penarikan Saldo',
        'date': _formatTanggalSekarang(),
        'amount': nominal,
        'isIncome': false,
      });
    });
  }

  String _formatTanggalSekarang() {
    final now = DateTime.now();
    return "${now.day.toString().padLeft(2, '0')} "
        "${_namaBulan(now.month)} ${now.year}";
  }

  String _namaBulan(int bulan) {
    const bulanList = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ];
    return bulanList[bulan];
  }

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      activeRoute: walletRoute,
      title: 'Wallet',
      content: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hai Admin,',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // ====== CARD INFORMASI ======
            Row(
              children: [
                _buildInfoCard(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Saldo Tersedia',
                  value: 'Rp ${saldo.toStringAsFixed(0)}',
                  subtitle: 'Update hari ini',
                  color: Colors.green.shade100,
                ),
                const SizedBox(width: 16),
                _buildInfoCard(
                  icon: Icons.arrow_downward,
                  title: 'Total Penarikan',
                  value: 'Rp ${totalPenarikan.toStringAsFixed(0)}',
                  subtitle: 'Bulan ini',
                  color: Colors.red.shade100,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ====== TOMBOL AKSI ======
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _showInputDialog(
                    context,
                    title: 'Tambah Saldo',
                    icon: Icons.add,
                    color: Colors.green.shade600,
                    onConfirm: _tambahSaldo,
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah Saldo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _showInputDialog(
                    context,
                    title: 'Tarik Saldo',
                    icon: Icons.arrow_upward,
                    color: Colors.orange.shade600,
                    onConfirm: _tarikSaldo,
                  ),
                  icon: const Icon(Icons.arrow_upward),
                  label: const Text('Tarik Saldo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ====== RIWAYAT TRANSAKSI ======
            const Text(
              'Riwayat Transaksi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            Column(
              children: transaksi.map((item) {
                return _buildTransactionTile(
                  title: item['title'],
                  date: item['date'],
                  amount:
                      "${item['isIncome'] ? '+' : '-'} Rp ${item['amount'].toStringAsFixed(0)}",
                  isIncome: item['isIncome'],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ========== CARD SALDO ==========
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // biar tinggi fleksibel
          children: [
            Icon(icon, color: Colors.black54, size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========== ITEM TRANSAKSI ==========
  Widget _buildTransactionTile({
    required String title,
    required String date,
    required String amount,
    required bool isIncome,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              isIncome ? Colors.green.shade100 : Colors.red.shade100,
          child: Icon(
            isIncome ? Icons.arrow_downward : Icons.arrow_upward,
            color: isIncome ? Colors.green : Colors.red,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(date),
        trailing: Text(
          amount,
          style: TextStyle(
            color: isIncome ? Colors.green.shade700 : Colors.red.shade700,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ========== DIALOG INPUT ==========
  void _showInputDialog(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required Function(double) onConfirm,
  }) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Masukkan nominal (Rp)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final nominal = double.tryParse(controller.text);
              if (nominal != null && nominal > 0) {
                onConfirm(nominal);
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Masukkan nominal yang valid!'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
            ),
            child: const Text('Konfirmasi'),
          ),
        ],
      ),
    );
  }
}
