import 'package:flutter/material.dart';
import 'data_sketsa.dart';
import 'dekorasi.dart';
import 'form_tambah.dart';
import 'pengaturan.dart';
import 'halaman_beranda.dart';
import 'halaman_galeri.dart';
import 'halaman_favorit.dart';
import 'halaman_tentang.dart';

// ============================================================================
// HALAMAN UTAMA (RESPONSIF)
// - Layar sempit (HP)  : menu kapsul melayang di bawah
// - Layar lebar (Chrome): menu samping vertikal berbentuk kapsul
// ============================================================================
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int nomorHalaman = 0;

  final List<String> judulAppbar = [
    'sketsaku.art',
    'explore vault',
    'saved faves',
    'artist profile',
  ];

  final List<String> labelNav = ['Feed', 'Vault', 'Faves', 'Me'];

  final List<IconData> ikonMati = [
    Icons.auto_awesome_outlined,
    Icons.grid_view_outlined,
    Icons.favorite_border_rounded,
    Icons.face_retouching_natural_outlined,
  ];

  final List<IconData> ikonAktif = [
    Icons.auto_awesome,
    Icons.grid_view_rounded,
    Icons.favorite_rounded,
    Icons.face,
  ];

  void pindahHalaman(int nomor) {
    setState(() {
      nomorHalaman = nomor;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool layarLebar = MediaQuery.of(context).size.width >= 800;

    // Semua halaman berada di dalam IndexedStack agar posisinya tidak hilang.
    // ValueListenableBuilder membangun ulang halaman setiap kali ada karya baru
    // (versiData berubah), jadi halaman dibuat TANPA 'const'.
    final isi = ValueListenableBuilder<int>(
      valueListenable: versiData,
      builder: (context, versi, child) {
        return IndexedStack(
          index: nomorHalaman,
          sizing: StackFit.expand,
          children: [
            HalamanBeranda(pindahHalaman: pindahHalaman),
            HalamanGaleri(),
            HalamanFavorit(),
            HalamanTentang(),
          ],
        );
      },
    );

    // Kolom utama: judul + pita teks berjalan + isi halaman
    final kolomUtama = Column(
      children: [
        _buatHeader(layarLebar),
        const PitaTeks(),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: SizedBox.expand(child: isi),
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      body: LatarKertas(
        child: SafeArea(
          child: layarLebar
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buatSisiNav(),
                    Expanded(child: kolomUtama),
                  ],
                )
              : kolomUtama,
        ),
      ),
      // Tombol plus (+) untuk menambah karya baru.
      // Tombol ini HANYA ada jika modePemilik = true (lihat pengaturan.dart).
      // Di versi yang dipublikasikan, tombol ini tidak ada sama sekali.
      floatingActionButton: !modePemilik
          ? null
          : FloatingActionButton.extended(
        onPressed: () => bukaFormTambah(context),
        backgroundColor: warnaLime,
        foregroundColor: warnaHitam,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: warnaHitam, width: 1.5),
        ),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'add sketch',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      bottomNavigationBar: layarLebar ? null : _buatKapsulNav(),
    );
  }

  // Judul halaman + lencana tahun + coretan pink
  Widget _buatHeader(bool layarLebar) {
    return Padding(
      padding: EdgeInsets.fromLTRB(layarLebar ? 28 : 20, 12, 20, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    judulAppbar[nomorHalaman],
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 26,
                      letterSpacing: -1,
                      color: warnaHitam,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: warnaLime,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: warnaHitam, width: 1),
                    ),
                    child: const Text(
                      '2026',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: warnaHitam,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              const GarisCoretan(lebar: 96, warna: warnaPink),
            ],
          ),
          const Spacer(),
          if (layarLebar)
            const Stiker(
              teks: '100% handmade',
              ikon: Icons.gesture,
              warna: warnaLilac,
              sudut: 0.04,
            ),
        ],
      ),
    );
  }

  // ---------- MENU SAMPING (layar lebar / Chrome) ----------
  Widget _buatSisiNav() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
      child: Container(
        width: 88,
        decoration: BoxDecoration(
          color: warnaHitam,
          borderRadius: BorderRadius.circular(36),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.brush_rounded, color: warnaLime, size: 28),
            const SizedBox(height: 24),
            for (int i = 0; i < 4; i++) _itemSisi(i),
          ],
        ),
      ),
    );
  }

  Widget _itemSisi(int i) {
    final bool aktif = nomorHalaman == i;
    final Color warnaTeks = aktif ? warnaHitam : Colors.white70;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => pindahHalaman(i),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 64,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: aktif ? warnaLime : Colors.transparent,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(aktif ? ikonAktif[i] : ikonMati[i],
                    size: 22, color: warnaTeks),
                const SizedBox(height: 4),
                Text(
                  labelNav[i].toLowerCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: warnaTeks,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- MENU KAPSUL MELAYANG (layar sempit / HP) ----------
  Widget _buatKapsulNav() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: warnaHitam,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (int i = 0; i < 4; i++) _itemKapsul(i),
          ],
        ),
      ),
    );
  }

  Widget _itemKapsul(int i) {
    final bool aktif = nomorHalaman == i;
    return GestureDetector(
      onTap: () => pindahHalaman(i),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: aktif ? warnaLime : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Icon(
              aktif ? ikonAktif[i] : ikonMati[i],
              size: 20,
              color: aktif ? warnaHitam : Colors.white70,
            ),
            if (aktif) ...[
              const SizedBox(width: 6),
              Text(
                labelNav[i],
                style: const TextStyle(
                  color: warnaHitam,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
