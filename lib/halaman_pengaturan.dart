import 'package:flutter/material.dart';

// HALAMAN 4: Pengaturan (pilihan yang bisa diubah pengguna)
class HalamanPengaturan extends StatefulWidget {
  const HalamanPengaturan({super.key});

  @override
  State<HalamanPengaturan> createState() => _HalamanPengaturanState();
}

class _HalamanPengaturanState extends State<HalamanPengaturan> {
  bool notifikasi = true;
  bool strukEmail = false;
  String bahasa = 'Indonesia';
  double volume = 50;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          title: const Text('Notifikasi pesanan'),
          value: notifikasi,
          onChanged: (nilai) {
            setState(() {
              notifikasi = nilai;
            });
          },
        ),
        CheckboxListTile(
          title: const Text('Kirim struk ke email'),
          value: strukEmail,
          onChanged: (nilai) {
            setState(() {
              strukEmail = nilai!;
            });
          },
        ),
        Row(
          children: [
            const SizedBox(width: 16),
            const Text('Bahasa: '),
            const SizedBox(width: 12),
            DropdownButton<String>(
              value: bahasa,
              items: ['Indonesia', 'English']
                  .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                  .toList(),
              onChanged: (pilihan) {
                setState(() {
                  bahasa = pilihan!;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('Volume bunyi notifikasi: ${volume.round()}'),
        ),
        Slider(
          value: volume,
          min: 0,
          max: 100,
          onChanged: (nilai) {
            setState(() {
              volume = nilai;
            });
          },
        ),
        const SizedBox(height: 16),
        Center(
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pengaturan disimpan')),
              );
            },
            child: const Text('Simpan'),
          ),
        ),
      ],
    );
  }
}
