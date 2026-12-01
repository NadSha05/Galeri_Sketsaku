import 'package:flutter/material.dart';
import 'halaman_beranda.dart';

// Fungsi pertama yang dijalankan saat aplikasi dibuka
void main() {
  runApp(const KopiKitaApp());
}

class KopiKitaApp extends StatelessWidget {
  const KopiKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kopi Kita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.brown),
      home: const HalamanBeranda(), // halaman pertama
    );
  }
}
