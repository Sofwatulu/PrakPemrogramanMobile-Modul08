import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home.dart';
import 'tujuan.dart';

void main() {
  // Pastikan binding Flutter siap sebelum menjalankan kode platform
  WidgetsFlutterBinding.ensureInitialized();

  // Atur UI overlay (seperti status bar) sekali saja saat aplikasi dimulai
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0081c9),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        // Urutkan rute agar lebih mudah dibaca, dimulai dari rute awal
        '/': (context) => const Home(),
        Tujuan.routeName: (context) => const Tujuan(),
      },
    );
  }
}