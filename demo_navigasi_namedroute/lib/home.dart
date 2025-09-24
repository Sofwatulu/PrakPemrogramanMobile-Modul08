import 'package:flutter/material.dart';

import 'screen_arguments.dart';
import 'tujuan.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Home'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ini halaman Home',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () {
                // Menggunakan constructor dengan parameter bernama agar lebih jelas
                const args = ScreenArguments(
                  title: 'Judul Game',
                  subtitle: 'Genre: Action',
                  description: 'Ini adalah deskripsi singkat dari game.',
                );

                Navigator.pushNamed(
                  context,
                  Tujuan.routeName,
                  arguments: args,
                );
              },
              child: const Text('Ke Halaman Tujuan'),
            ),
          ],
        ),
      ),
    );
  }
}