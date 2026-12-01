import 'package:flutter/material.dart';
import 'model_menu.dart';
import 'halaman_ringkasan.dart';

// HALAMAN 3: Form pemesanan
// Bisa dibuka dari menu bawah, atau dari daftar Menu Kopi
class HalamanPesan extends StatefulWidget {
  final MenuKopi? menu; // boleh kosong
  final bool tampilkanAppBar;

  const HalamanPesan({super.key, this.menu, this.tampilkanAppBar = false});

  @override
  State<HalamanPesan> createState() => _HalamanPesanState();
}

class _HalamanPesanState extends State<HalamanPesan> {
  // Variabel untuk menyimpan pilihan pengguna
  final TextEditingController namaController = TextEditingController();
  late MenuKopi menuDipilih;
  double jumlah = 1;
  String ukuran = 'Kecil';
  bool extraShot = false;
  bool bawaPulang = false;

  @override
  void initState() {
    super.initState();
    // kalau menu tidak dikirim, pakai menu pertama
    menuDipilih = widget.menu ?? daftarMenu[0];
  }

  // Menghitung total harga
  int hitungTotal() {
    int harga = menuDipilih.harga;

    if (ukuran == 'Sedang') {
      harga = harga + 3000;
    } else if (ukuran == 'Besar') {
      harga = harga + 6000;
    }

    if (extraShot) {
      harga = harga + 4000;
    }

    return harga * jumlah.round();
  }

  // Dipanggil saat tombol Pesan ditekan
  void pesan() {
    // cek nama tidak boleh kosong
    if (namaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama harus diisi!')),
      );
      return;
    }

    // pindah ke halaman ringkasan sambil membawa data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanRingkasan(
          menu: menuDipilih,
          nama: namaController.text,
          jumlah: jumlah.round(),
          ukuran: ukuran,
          extraShot: extraShot,
          bawaPulang: bawaPulang,
          total: hitungTotal(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.tampilkanAppBar
          ? AppBar(title: Text('Pesan ${menuDipilih.nama}'))
          : null,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Pilih menu
          Row(
            children: [
              const Text('Menu: '),
              const SizedBox(width: 12),
              DropdownButton<MenuKopi>(
                value: menuDipilih,
                items: daftarMenu
                    .map((m) => DropdownMenuItem(value: m, child: Text(m.nama)))
                    .toList(),
                onChanged: (pilihan) {
                  setState(() {
                    menuDipilih = pilihan!;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 2. Input nama
          TextField(
            controller: namaController,
            decoration: const InputDecoration(
              labelText: 'Nama pemesan',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          // 3. Slider jumlah
          Text('Jumlah: ${jumlah.round()} gelas'),
          Slider(
            value: jumlah,
            min: 1,
            max: 10,
            divisions: 9,
            onChanged: (nilai) {
              setState(() {
                jumlah = nilai;
              });
            },
          ),

          // 4. Pilihan ukuran
          Row(
            children: [
              const Text('Ukuran: '),
              const SizedBox(width: 12),
              DropdownButton<String>(
                value: ukuran,
                items: ['Kecil', 'Sedang', 'Besar']
                    .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                    .toList(),
                onChanged: (pilihan) {
                  setState(() {
                    ukuran = pilihan!;
                  });
                },
              ),
            ],
          ),

          // 5. Checkbox tambahan
          CheckboxListTile(
            title: const Text('Extra shot (+Rp 4.000)'),
            value: extraShot,
            onChanged: (nilai) {
              setState(() {
                extraShot = nilai!;
              });
            },
          ),

          // 6. Switch bawa pulang
          SwitchListTile(
            title: const Text('Bawa pulang'),
            value: bawaPulang,
            onChanged: (nilai) {
              setState(() {
                bawaPulang = nilai;
              });
            },
          ),
          const SizedBox(height: 16),

          // Total harga
          Text(
            'Total: ${formatRupiah(hitungTotal())}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Tombol pesan
          ElevatedButton(
            onPressed: pesan,
            child: const Text('Pesan Sekarang'),
          ),
        ],
      ),
    );
  }
}
