import 'package:flutter/material.dart';
import '../screens/admin_layout.dart';

const String profileRoute = '/profile';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String nama = "Admin BuburKu";
  String email = "admin@buburku.com";
  String jabatan = "Administrator";
  String telepon = "0812-3456-7890";
  String alamat = "Jl. Sudirman No. 15, Jakarta Selatan";

  double saldoAwal = 2500000; // Dummy (bisa disesuaikan seperti di Wallet)

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      activeRoute: profileRoute,
      title: "Profil Admin",
      content: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.orangeAccent,
                  child: Icon(Icons.person, size: 55, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(email, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 16),

                _buildProfileTile("Jabatan", jabatan, Icons.badge_outlined),
                _buildProfileTile("Nomor Telepon", telepon, Icons.phone),
                _buildProfileTile("Alamat", alamat, Icons.location_on_outlined),
                _buildProfileTile(
                  "Saldo Awal",
                  "Rp ${saldoAwal.toStringAsFixed(0)}",
                  Icons.account_balance_wallet_outlined,
                ),

                const SizedBox(height: 20),

                // Tombol Balancing
                ElevatedButton.icon(
                  onPressed: () => _showBalancingDialog(context),
                  icon: const Icon(Icons.calculate_outlined, size: 18),
                  label: const Text("Balancing"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(160, 40),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                ),

                const SizedBox(height: 12),

                // Tombol Edit Profil
                ElevatedButton.icon(
                  onPressed: () => _showEditProfileDialog(context),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text("Edit Profil"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(160, 40),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                ),

                const SizedBox(height: 12),

                // Tombol Logout
                ElevatedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout_outlined, size: 18),
                  label: const Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(160, 40),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile(String title, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showBalancingDialog(BuildContext context) {
    final saldoHariIniController = TextEditingController();
    final saldoAktualController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        double? selisih;
        double? totalSaldo;

        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Balancing Saldo"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: saldoHariIniController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Saldo Hari Ini",
                      prefixIcon: Icon(Icons.today),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: saldoAktualController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Saldo Aktual",
                      prefixIcon: Icon(Icons.account_balance),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (selisih != null && totalSaldo != null)
                    Column(
                      children: [
                        Text(
                          "Selisih: Rp ${selisih!.abs().toStringAsFixed(0)}",
                          style: TextStyle(
                            color:
                                selisih! >= 0 ? Colors.green : Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          selisih! >= 0 ? "(Surplus)" : "(Defisit)",
                          style: TextStyle(
                            color:
                                selisih! >= 0 ? Colors.green : Colors.redAccent,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Total Saldo Akhir: Rp ${totalSaldo!.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Tutup"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final double saldoHariIni =
                        double.tryParse(saldoHariIniController.text) ?? 0;
                    final double saldoAktual =
                        double.tryParse(saldoAktualController.text) ?? 0;

                    final double hasilSelisih = saldoAktual - saldoHariIni;
                    final double hasilTotal = saldoAwal + hasilSelisih;

                    setStateDialog(() {
                      selisih = hasilSelisih;
                      totalSaldo = hasilTotal;
                    });

                    setState(() {
                      saldoAwal = hasilTotal;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Hitung"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final namaController = TextEditingController(text: nama);
    final emailController = TextEditingController(text: email);
    final telpController = TextEditingController(text: telepon);
    final alamatController = TextEditingController(text: alamat);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Profil"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: namaController, decoration: const InputDecoration(labelText: "Nama")),
              TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
              TextField(controller: telpController, decoration: const InputDecoration(labelText: "Nomor Telepon")),
              TextField(controller: alamatController, decoration: const InputDecoration(labelText: "Alamat")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                nama = namaController.text;
                email = emailController.text;
                telepon = telpController.text;
                alamat = alamatController.text;
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi Logout"),
        content: const Text("Apakah Anda yakin ingin logout?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login'); // Langsung ke halaman login
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
