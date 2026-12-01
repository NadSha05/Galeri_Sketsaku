import 'package:flutter/material.dart';
import 'model_menu.dart';
import 'halaman_pesan.dart';

// HALAMAN 2: Menu Kopi (ketuk menu untuk memesan)
class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: daftarMenu.length,
      itemBuilder: (context, index) {
        final menu = daftarMenu[index];
        return ListTile(
          leading: const Icon(Icons.coffee, color: Colors.brown),
          title: Text(menu.nama),
          subtitle: Text(formatRupiah(menu.harga)),
          trailing: const Icon(Icons.arrow_forward),
          onTap: () {
            // buka halaman pesan untuk menu yang diketuk
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    HalamanPesan(menu: menu, tampilkanAppBar: true),
              ),
            );
          },
        );
      },
    );
  }
}