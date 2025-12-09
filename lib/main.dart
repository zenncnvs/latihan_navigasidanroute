import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/second_screen.dart';

void main() {
  runApp(const MyApp());
}

// Konfigurasi GoRouter
final GoRouter _router = GoRouter(
  initialLocation: '/', // Rute awal saat aplikasi dibuka
  routes: [
    // Rute untuk Home
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    // Rute untuk Second Screen
    GoRoute(path: '/second', builder: (context, state) => const SecondScreen()),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan konstruktor .router
    return MaterialApp.router(
      title: 'Latihan Go Router',
      routerConfig: _router, // Masukkan konfigurasi router di sini
    );
  }
}
