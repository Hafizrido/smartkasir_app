
import 'dart:async';
import 'package:flutter/material.dart';
import 'main_navigation_page.dart';

// Halaman pembuka aplikasi SmartKasir
class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() =>
      _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  // Durasi hitung mundur 10 detik
  int _durasiDetik = 10;

  // Variabel timer
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _mulaiHitungMundur();
  }

  // Fungsi hitung mundur
  void _mulaiHitungMundur() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_durasiDetik > 1) {
          setState(() {
            _durasiDetik--;
          });
        } else {
          _timer?.cancel();

          if (!mounted) return;

          // Pindah ke halaman navigasi utama
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const MainNavigationPage(),
            ),
          );
        }
      },
    );
  }

  // Membersihkan timer
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E3A8A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LOGO APLIKASI
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.point_of_sale_rounded,
                size: 72,
                color: Color(0xFF1E3A8A),
              ),
            ),

            const SizedBox(height: 24),

            // NAMA APLIKASI
            const Text(
              'SmartKasir',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 6),

            // TAGLINE
            const Text(
              'Aplikasi Kasir Point of Sale Digital',
              style: TextStyle(
                fontSize: 13,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 36),

            // ANIMASI LOADING
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                color: Colors.amber,
                strokeWidth: 3,
              ),
            ),

            const SizedBox(height: 14),

            // TAMPILAN TIMER
            Text(
              'Memuat data toko ($_durasiDetik detik)...',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 40),

            // FOOTER
            Text(
              'Versi 1.0.0 — Modul Pertemuan 10',
              style: TextStyle(
                fontSize: 11,
                color: Colors.blue.shade200,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
