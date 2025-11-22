import 'package:flutter/material.dart';

// Import semua halaman yang digunakan
import 'screens/auth_screens.dart';
import 'screens/dashboard_screen.dart';
import 'screens/pesanan_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/profile.dart'; // ✅ Pastikan file ini benar-benar ada di folder screens/

void main() {
  runApp(const BuburKuApp());
}

class BuburKuApp extends StatelessWidget {
  const BuburKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BuburKu Admin Panel',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
      ),

      // ✅ route utama
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreenBuburKu(),
        '/dashboard': (context) => const DashboardScreen(),
        '/pesanan': (context) => const PesananScreen(),
        '/menu': (context) => const MenuScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/profile': (context) => const ProfileScreen(), // ✅ tambahkan const (aman)
      },
    );
  }
}
