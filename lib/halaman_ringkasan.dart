import 'package:flutter/material.dart';
import 'model_menu.dart';

// TAMPILAN 3: Ringkasan pesanan
// Memakai StatelessWidget karena isinya tidak berubah
class HalamanRingkasan extends StatelessWidget {
  final MenuKopi menu;
  final String nama;
  final int jumlah;
  final String ukuran;
  final bool extraShot;
  final bool bawaPulang;
  final int total;

  const HalamanRingkasan({
    super.key,
    required this.menu,
    required this.nama,
    required this.jumlah,
    required this.ukuran,
    required this.extraShot,
    required this.bawaPulang,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesanan Berhasil')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(Icons.check_circle, color: Colors.green, size: 80),
            ),
            const SizedBox(height: 16),
            Text('Terima kasih, $nama!',
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text('Menu: ${menu.nama}'),
            Text('Jumlah: $jumlah gelas'),
            Text('Ukuran: $ukuran'),
            Text('Extra shot: ${extraShot ? "Ya" : "Tidak"}'),
            Text('Bawa pulang: ${bawaPulang ? "Ya" : "Tidak"}'),
            const SizedBox(height: 16),
            Text(
              'Total: ${formatRupiah(total)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // kembali ke halaman paling awal
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  }
}
