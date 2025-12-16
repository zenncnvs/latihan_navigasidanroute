import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Ganti dari StatelessWidget menjadi StatefulWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Tambahkan variabel state untuk mengontrol animasi
  bool _isExpanded = false; //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen (Animasi)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. Bungkus AnimatedContainer dengan GestureDetector
            GestureDetector(
              // Saat di-tap, ubah status dan trigger rebuild dengan setState() [cite: 110]
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              // 2. Widget Animasi Utama: AnimatedContainer [cite: 111]
              child: AnimatedContainer(
                // Durasi animasi WAJIB ada
                duration: const Duration(seconds: 1),
                // Kurva untuk membuat gerakan lebih natural [cite: 114]
                curve: Curves.easeInOut,

                // Properti yang dianimasikan berdasarkan state _isExpanded:
                width: _isExpanded ? 200.0 : 100.0, // [cite: 115]
                height: _isExpanded ? 200.0 : 100.0, // [cite: 117]

                decoration: BoxDecoration(
                  color: _isExpanded
                      ? Colors.deepPurple
                      : Colors.pinkAccent, // [cite: 120]
                  borderRadius: BorderRadius.circular(
                    _isExpanded ? 50.0 : 10.0,
                  ), // [cite: 121]
                ),

                child: Center(
                  child: Text(
                    _isExpanded ? 'CIUT' : 'TAP SAYA', // [cite: 126]
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            // Tombol Navigasi yang sudah ada (menggunakan GoRouter)
            ElevatedButton(
              onPressed: () {
                context.push('/second');
              },
              child: const Text('Buka Second Screen (Navigasi)'),
            ),
          ],
        ),
      ),
    );
  }
}
