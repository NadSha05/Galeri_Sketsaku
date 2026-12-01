import 'package:flutter/material.dart';
import 'model_menu.dart';
import 'halaman_ringkasan.dart';

// TAMPILAN 2: Form pemesanan
// Memakai StatefulWidget karena isinya bisa berubah
class HalamanPesan extends StatefulWidget {
  final MenuKopi menu;

  const HalamanPesan({super.key, required this.menu});

  @override
  State<HalamanPesan> createState() => _HalamanPesanState();
}

class _HalamanPesanState extends State<HalamanPesan> {
  // Variabel untuk menyimpan pilihan pengguna
  final TextEditingController namaController = TextEditingController();
  double jumlah = 1;
  String ukuran = 'Kecil';
  bool extraShot = false;
  bool bawaPulang = false;

  // Menghitung total harga
  int hitungTotal() {
    int harga = widget.menu.harga;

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
          menu: widget.menu,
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
      appBar: AppBar(title: Text('Pesan ${widget.menu.nama}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Input nama
          TextField(
            controller: namaController,
            decoration: const InputDecoration(
              labelText: 'Nama pemesan',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          // 2. Slider jumlah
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

          // 3. Pilihan ukuran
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

          // 4. Checkbox tambahan
          CheckboxListTile(
            title: const Text('Extra shot (+Rp 4.000)'),
            value: extraShot,
            onChanged: (nilai) {
              setState(() {
                extraShot = nilai!;
              });
            },
          ),

          // 5. Switch bawa pulang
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
