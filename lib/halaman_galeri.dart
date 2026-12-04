import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart';
import 'dekorasi.dart';
import 'gambar_sketsa.dart';
import 'halaman_detail.dart';

// Variasi kemiringan kartu (dalam satuan putaran) agar terkesan ditempel manual
const List<double> miringan = [-0.006, 0.005, -0.003, 0.007];

// ============================================================================
// HALAMAN GALERI (FILTER ALAT + GRID POLAROID RESPONSIF)
// ============================================================================
class HalamanGaleri extends StatefulWidget {
  const HalamanGaleri({super.key});

  @override
  State<HalamanGaleri> createState() => _HalamanGaleriState();
}

class _HalamanGaleriState extends State<HalamanGaleri> {
  String alatDipilih = 'Semua';

  // Mengumpulkan nomor asli karya yang sesuai dengan filter
  List<int> nomorTampil() {
    final hasil = <int>[];
    for (int i = 0; i < daftarSketsa.length; i++) {
      if (alatDipilih == 'Semua' || daftarSketsa[i].alat == alatDipilih) {
        hasil.add(i);
      }
    }
    return hasil;
  }

  @override
  Widget build(BuildContext context) {
    final tampil = nomorTampil();

    return Column(
      children: [
        // ====================================================================
        // 1. FILTER PIL (ALAT GAMBAR)
        // ====================================================================
        SizedBox(
          height: 54,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            children: ['Semua', ...daftarAlat].map((alat) {
              final isSelected = alatDipilih == alat;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => setState(() => alatDipilih = alat),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? warnaLime : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? warnaHitam
                              : const Color(0xFFDCDCD6),
                          width: 1.3,
                        ),
                        boxShadow: isSelected
                            ? const [
                                BoxShadow(
                                    color: warnaHitam, offset: Offset(2, 2))
                              ]
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          alat.toLowerCase(),
                          style: TextStyle(
                            color: warnaHitam,
                            fontWeight:
                                isSelected ? FontWeight.w800 : FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        // ====================================================================
        // 2. GRID KARTU (JUMLAH KOLOM OTOMATIS MENGIKUTI LEBAR LAYAR)
        // ====================================================================
        Expanded(
          child: tampil.isEmpty
              ? const Center(
                  child: Text('no artworks yet 👀',
                      style: TextStyle(color: Colors.grey)),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 250,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 22,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: tampil.length,
                  itemBuilder: (context, index) {
                    final nomor = tampil[index];
                    return KartuPolaroid(
                      sketsa: daftarSketsa[nomor],
                      miring: miringan[index % 4],
                      warnaSelotip: index.isEven ? warnaLilac : warnaLime,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HalamanDetail(nomor: nomor),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ============================================================================
// KARTU POLAROID (MEMBESAR & LURUS SAAT KURSOR MENGARAH KE KARTU DI CHROME)
// ============================================================================
class KartuPolaroid extends StatefulWidget {
  final Sketsa sketsa;
  final double miring;
  final Color warnaSelotip;
  final VoidCallback onTap;

  const KartuPolaroid({
    super.key,
    required this.sketsa,
    required this.miring,
    required this.warnaSelotip,
    required this.onTap,
  });

  @override
  State<KartuPolaroid> createState() => _KartuPolaroidState();
}

class _KartuPolaroidState extends State<KartuPolaroid> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final sketsa = widget.sketsa;
    final int jumlahSlide = sketsa.daftarGambar.length;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hover ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 180),
          child: AnimatedRotation(
            turns: _hover ? 0 : widget.miring,
            duration: const Duration(milliseconds: 180),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: warnaHitam, width: 1.3),
                      boxShadow: [
                        BoxShadow(
                          color: warnaHitam,
                          offset: _hover ? const Offset(6, 6) : const Offset(3, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Bagian atas: gambar + lencana jumlah foto
                        Expanded(
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: GambarSketsa(
                                    path: sketsa.daftarGambar.first),
                              ),
                              if (jumlahSlide > 1)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: warnaHitam.withValues(alpha: 0.85),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.layers_rounded,
                                            size: 12, color: warnaLime),
                                        const SizedBox(width: 4),
                                        Text(
                                          '$jumlahSlide',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        // Bagian bawah: judul + hashtag alat
                        Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sketsa.judul,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '#${sketsa.alat.toLowerCase()}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Selotip penempel di atas kartu
                Positioned(
                  top: -9,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Selotip(
                      sudut: widget.miring > 0 ? 0.05 : -0.05,
                      warna: widget.warnaSelotip,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
