import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini Halaman Utama'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Menggunakan context.push
                // Ini akan menumpuk halaman baru di atas halaman ini
                context.push('/second'); 
              },
              child: const Text('Buka Second Screen'),
            ),
          ],
        ),
      ),
    );
  }
}