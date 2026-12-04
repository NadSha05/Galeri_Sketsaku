import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart';
import 'gambar_sketsa.dart';
import 'halaman_detail.dart';

// ============================================================================
// HALAMAN FAVORIT (SAVED FAVES - REAKTIF DENGAN VALUENOTIFIER)
// ============================================================================
class HalamanFavorit extends StatelessWidget {
  const HalamanFavorit({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder otomatis memperbarui tampilan saat daftarFavorit berubah
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ValueListenableBuilder<List<int>>(
      valueListenable: daftarFavorit,
      builder: (context, favorit, child) {
        
        // ====================================================================
        // 1. EMPTY STATE ESTETIS (SAAT BELUM ADA KARYA YANG DISUKAI)
        // ====================================================================
        if (favorit.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8F852), // Lingkaran hijau neon
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF141414), width: 1.5),
                    ),
                    child: const Icon(
                      Icons.favorite_border_rounded,
                      size: 38,
                      color: Color(0xFF141414),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'no faves saved yet ✨',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'tap "save to faves" on any sketch\nyou want to keep in your moodboard.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),
          );
        }

        // ====================================================================
        // 2. DAFTAR KARTU FAVORIT (NEO-BRUTALISM LIST CARDS)
        // ====================================================================
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          itemCount: favorit.length,
          itemBuilder: (context, index) {
            final nomor = favorit[index]; // Mengambil nomor indeks asli karya
            final sketsa = daftarSketsa[nomor];

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () {
                  // Membuka halaman rincian karya saat kartu ditekan
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HalamanDetail(nomor: nomor),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF141414), width: 1.3),
                  ),
                  child: Row(
                    children: [
                      // Thumbnail Gambar Mini Kotak Membulat
                      Container(
                        width: 66,
                        height: 66,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF141414), width: 1),
                        ),
                        child: GambarSketsa(path: sketsa.daftarGambar.first),
                      ),
                      const SizedBox(width: 14),

                      // Judul & Lencana Hashtag Alat
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sketsa.judul,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F3EF),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF141414), width: 0.9),
                              ),
                              child: Text(
                                '#${sketsa.alat.toLowerCase()}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Tombol Hapus dari Daftar Favorit
                      IconButton(
                        onPressed: () => ubahFavorit(nomor),
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF4D6D).withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            color: Color(0xFFFF4D6D),
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
        ),
      ),
    );
  }
}
