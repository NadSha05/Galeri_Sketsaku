import 'package:flutter/material.dart';
import 'model_menu.dart';
import 'halaman_pesan.dart';

// TAMPILAN 1: Beranda (daftar menu kopi)
class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kopi Kita')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Selamat datang! Pilih kopi favoritmu:',
              style: TextStyle(fontSize: 18),
            ),
          ),
          // Daftar menu dibuat dari data di model_menu.dart
          Expanded(
            child: ListView.builder(
              itemCount: daftarMenu.length,
              itemBuilder: (context, index) {
                final menu = daftarMenu[index];
                return ListTile(
                  leading: const Icon(Icons.coffee),
                  title: Text(menu.nama),
                  subtitle: Text(formatRupiah(menu.harga)),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    // pindah ke halaman pesan
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HalamanPesan(menu: menu),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
