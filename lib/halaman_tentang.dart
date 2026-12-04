import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart';

// ============================================================================
// HALAMAN PROFIL SENIMAN (CREATOR CARD & MEDIA BREAKDOWN)
// ============================================================================
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  // Identitas Profil Seniman
  final String username = 'n.s_05116';
  final String role = 'visual artist • std. N_S.';
  final String bio = 'sketching feelings in monochrome ✨\nig: @ndysh_zaa';

  // Menghitung jumlah karya per media alat secara otomatis dari database
  int hitungKarya(String alat) {
    int jumlah = 0;
    for (final s in daftarSketsa) {
      if (s.alat == alat) {
        jumlah++;
      }
    }
    return jumlah;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // ====================================================================
        // 1. KARTU PROFIL UTAMA (CREATOR CARD)
        // ====================================================================
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFF141414), width: 1.4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Avatar dengan Bingkai Hijau Neon
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8F852),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF141414), width: 1.5),
                    ),
                    child: const CircleAvatar(
                      radius: 34,
                      backgroundColor: Color(0xFF141414),
                      child: Icon(Icons.brush_rounded, size: 30, color: Color(0xFFD8F852)),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Deretan Statistik Profil
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStat('artworks', '${daftarSketsa.length}'),
                        _buildStat('followers', '180'),
                        _buildStat('following', '42'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Username & Ikon Verifikasi
              Row(
                children: [
                  Text(
                    '@$username',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.verified_rounded, size: 18, color: Color(0xFF141414)),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                role,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                bio,
                style: const TextStyle(fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 16),

              // Tombol Aksi Profil (Edit & Share)
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('edit profile coming soon ✨')),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF141414),
                        foregroundColor: const Color(0xFFD8F852),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'edit profile',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('profile link copied! 🔗')),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF141414),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF141414), width: 1.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'share link',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // ====================================================================
        // 2. KARTU STATISTIK MEDIA ALAT (MEDIA BREAKDOWN BENTO BOX)
        // ====================================================================
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFF141414), width: 1.4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'media breakdown 📊',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'tools used across all archived sketches',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 14),

              // Lencana Statistik Otomatis Per Alat Gambar
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: daftarAlat.map((alat) {
                  final jumlah = hitungKarya(alat);
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8F852),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF141414), width: 1.2),
                    ),
                    child: Text(
                      '${alat.toLowerCase()} ($jumlah)',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF141414),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
        ),
      ),
    );
  }

  // Helper Kolom Angka & Label Statistik (Prinsip DRY)
  Widget _buildStat(String label, String count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
