import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Halaman Kedua Berhasil Dibuka!'),
            // Tombol back sudah otomatis ada di AppBar,
            // tapi kalau mau bikin tombol manual untuk pop:
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                 // Kembali ke layar sebelumnya
                 Navigator.pop(context); // 
              },
              child: const Text('Kembali (Pop)'),
            )
          ],
        ),
      ),
    );
  }
}