import 'package:flutter/material.dart';
import 'halaman_beranda.dart';
import 'halaman_menu.dart';
import 'halaman_pesan.dart';
import 'halaman_pengaturan.dart';

// HALAMAN UTAMA: tempat menu navigasi
// Ada 2 menu: Drawer (menu samping) dan Bottom Navigation (menu bawah)
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // nomor halaman yang sedang dibuka (0 sampai 3)
  int nomorHalaman = 0;

  final List<String> judul = ['Beranda', 'Menu Kopi', 'Pesan', 'Pengaturan'];

  // Fungsi untuk pindah halaman
  void pindahHalaman(int nomor) {
    setState(() {
      nomorHalaman = nomor;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Daftar 4 halaman
    final List<Widget> halaman = [
      HalamanBeranda(pindahHalaman: pindahHalaman),
      const HalamanMenu(),
      const HalamanPesan(),
      const HalamanPengaturan(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(judul[nomorHalaman])),

      // MENU SAMPING (geser dari kiri atau tekan ikon garis tiga)
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.brown),
              child: Text(
                'Kopi Kita',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Beranda'),
              onTap: () {
                pindahHalaman(0);
                Navigator.pop(context); // tutup menu samping
              },
            ),
            ListTile(
              leading: const Icon(Icons.coffee),
              title: const Text('Menu Kopi'),
              onTap: () {
                pindahHalaman(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Pesan'),
              onTap: () {
                pindahHalaman(2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Pengaturan'),
              onTap: () {
                pindahHalaman(3);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // Isi halaman. IndexedStack menjaga isi form tidak hilang saat pindah menu
      body: IndexedStack(index: nomorHalaman, children: halaman),

      // MENU BAWAH
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: nomorHalaman,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: pindahHalaman,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Menu'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Pesan'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Pengaturan'),
        ],
      ),
    );
  }
}
