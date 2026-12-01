import 'package:flutter/material.dart';

// HALAMAN 1: Beranda (sambutan + tombol)
class HalamanBeranda extends StatelessWidget {
  // fungsi untuk pindah ke halaman lain di menu
  final Function(int) pindahHalaman;

  const HalamanBeranda({super.key, required this.pindahHalaman});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.coffee, size: 100, color: Colors.brown),
            const SizedBox(height: 16),
            const Text(
              'Selamat datang di Kopi Kita!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Mau minum apa hari ini?'),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => pindahHalaman(1), // ke Menu Kopi
              icon: const Icon(Icons.coffee),
              label: const Text('Lihat Menu Kopi'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => pindahHalaman(2), // ke Pesan
              icon: const Icon(Icons.shopping_cart),
              label: const Text('Pesan Sekarang'),
            ),
          ],
        ),
      ),
    );
  }
}
