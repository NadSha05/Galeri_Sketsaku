import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart';
import 'dekorasi.dart';
import 'gambar_sketsa.dart';
import 'halaman_detail.dart';

// ============================================================================
// HALAMAN BERANDA (HERO + CAROUSEL KARTU DENGAN SELOTIP)
// ============================================================================
class HalamanBeranda extends StatefulWidget {
  final Function(int) pindahHalaman; // Callback untuk pindah ke tab Galeri

  const HalamanBeranda({super.key, required this.pindahHalaman});

  @override
  State<HalamanBeranda> createState() => _HalamanBerandaState();
}

class _HalamanBerandaState extends State<HalamanBeranda> {
  PageController? pengendali;
  double _fraksi = 0;
  int _halamanAktif = 0;

  // Lebar kartu menyesuaikan layar: di Chrome kartu lebih kecil, di HP lebih lebar
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final double lebar = MediaQuery.of(context).size.width;
    final double fraksiBaru = lebar >= 800 ? 0.36 : 0.84;
    if (pengendali == null || fraksiBaru != _fraksi) {
      pengendali?.dispose();
      _fraksi = fraksiBaru;
      pengendali = PageController(
        viewportFraction: fraksiBaru,
        initialPage: _halamanAktif,
      );
    }
  }

  @override
  void dispose() {
    pengendali?.dispose();
    super.dispose();
  }

  // Tombol panah bulat untuk menggeser carousel (berguna di Chrome)
  Widget _tombolPanah(IconData ikon, VoidCallback aksi) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(side: BorderSide(color: warnaHitam, width: 1.4)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: aksi,
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Icon(ikon, size: 20, color: warnaHitam),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final PageController kontrol = pengendali!;
    final int jumlahKarya = daftarSketsa.length < 5 ? daftarSketsa.length : 5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ====================================================================
        // 1. HERO: TULISAN BESAR + STIKER
        // ====================================================================
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'curated drops ✨',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'sketch your\nmood.',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        height: 1.0,
                        letterSpacing: -1.4,
                        color: warnaHitam,
                      ),
                    ),
                    SizedBox(height: 6),
                    GarisCoretan(lebar: 130, warna: warnaPink),
                  ],
                ),
              ),
              Stiker(
                teks: 'no digital',
                ikon: Icons.gesture,
                warna: warnaLime,
                sudut: -0.08,
              ),
            ],
          ),
        ),

        // ====================================================================
        // 2. CAROUSEL KARTU (SKALA + MIRING HALUS + SELOTIP)
        // ====================================================================
        Expanded(
          child: PageView.builder(
            controller: kontrol,
            itemCount: jumlahKarya,
            onPageChanged: (idx) => setState(() => _halamanAktif = idx),
            itemBuilder: (context, index) {
              final sketsa = daftarSketsa[index];
              final isCenter = _halamanAktif == index;

              return AnimatedScale(
                scale: isCenter ? 1.0 : 0.92,
                duration: const Duration(milliseconds: 250),
                child: AnimatedRotation(
                  turns: isCenter ? 0 : (index.isEven ? -0.004 : 0.004),
                  duration: const Duration(milliseconds: 250),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(6, 18, 6, 12),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HalamanDetail(nomor: index),
                            ),
                          );
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: Container(
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(22),
                                  border:
                                      Border.all(color: warnaHitam, width: 1.6),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: warnaHitam,
                                      offset: Offset(5, 5),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  children: [
                                    // Gambar sampul (foto pertama)
                                    Positioned.fill(
                                      child: GambarSketsa(
                                          path: sketsa.daftarGambar.first),
                                    ),
                                    // Lencana hashtag alat
                                    Positioned(
                                      top: 14,
                                      left: 14,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: warnaLime,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                              color: warnaHitam, width: 1.2),
                                        ),
                                        child: Text(
                                          '#${sketsa.alat.toLowerCase()}',
                                          style: const TextStyle(
                                            color: warnaHitam,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Gradasi gelap + judul + panah
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      bottom: 0,
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.transparent,
                                              Colors.black87
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                        ),
                                        padding: const EdgeInsets.fromLTRB(
                                            18, 32, 18, 18),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    sketsa.judul,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      letterSpacing: -0.5,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    sketsa.deskripsi,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      color: Colors.white70,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const CircleAvatar(
                                              radius: 18,
                                              backgroundColor: Colors.white,
                                              child: Icon(
                                                Icons.arrow_outward_rounded,
                                                size: 18,
                                                color: warnaHitam,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Selotip di tepi atas kartu
                            Positioned(
                              top: -10,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Selotip(
                                  sudut: index.isEven ? -0.06 : 0.06,
                                  warna:
                                      index.isEven ? warnaLilac : warnaLime,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // ====================================================================
        // 3. PANAH GESER + TOMBOL MENUJU GALERI
        // ====================================================================
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Row(
            children: [
              _tombolPanah(
                Icons.arrow_back_rounded,
                () => kontrol.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => widget.pindahHalaman(1),
                  style: FilledButton.styleFrom(
                    backgroundColor: warnaHitam,
                    foregroundColor: warnaLime,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.explore_outlined, size: 18),
                  label: Text(
                    'explore all ${daftarSketsa.length} artworks',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _tombolPanah(
                Icons.arrow_forward_rounded,
                () => kontrol.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
