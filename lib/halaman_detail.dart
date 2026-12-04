import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart';
import 'dekorasi.dart';
import 'gambar_sketsa.dart';

// ============================================================================
// HALAMAN DETAIL KARYA
// - HP     : gambar di atas, info di bawah
// - Chrome : gambar di kiri, info di kanan
// ============================================================================
class HalamanDetail extends StatefulWidget {
  final int nomor;

  const HalamanDetail({super.key, required this.nomor});

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sketsa = daftarSketsa[widget.nomor];
    final List<String> galeriGambar = sketsa.daftarGambar;

    final Size layar = MediaQuery.of(context).size;
    final bool layarLebar = layar.width >= 800;
    final double tinggiGambar = layarLebar
        ? (layar.height - 130).clamp(360.0, 720.0).toDouble()
        : 370;

    final bagianGambar = _buatBagianGambar(galeriGambar, tinggiGambar);
    final bagianInfo = _buatBagianInfo(sketsa);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: warnaHitam, width: 1.2),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                ),
              ),
            ),
          ),
        ),
        title: Text(
          'artwork #${widget.nomor + 1}',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: LatarKertas(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: layarLebar
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 18, 10, 20),
                          child: bagianGambar,
                        ),
                      ),
                      Expanded(
                        flex: 5,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(10, 18, 20, 24),
                          child: bagianInfo,
                        ),
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                    children: [
                      bagianGambar,
                      const SizedBox(height: 18),
                      bagianInfo,
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  // BINGKAI GAMBAR: GESER FOTO + ZOOM + SELOTIP
  // ==========================================================================
  Widget _buatBagianGambar(List<String> galeriGambar, double tinggi) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: tinggi,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: warnaHitam,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: warnaHitam, width: 1.8),
            boxShadow: const [
              BoxShadow(color: warnaHitam, offset: Offset(6, 6)),
            ],
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: galeriGambar.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, imgIndex) {
                  return InteractiveViewer(
                    panEnabled: true,
                    boundaryMargin: const EdgeInsets.all(20),
                    minScale: 0.5,
                    maxScale: 4.0,
                    child: Center(
                      child: GambarSketsa(
                        path: galeriGambar[imgIndex],
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),

              // Penghitung slide (contoh: 1 / 2)
              if (galeriGambar.length > 1)
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: warnaLime,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: warnaHitam, width: 1.2),
                    ),
                    child: Text(
                      '${_currentIndex + 1} / ${galeriGambar.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: warnaHitam,
                      ),
                    ),
                  ),
                ),

              // Indikator titik memanjang
              if (galeriGambar.length > 1)
                Positioned(
                  bottom: 14,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(galeriGambar.length, (index) {
                      final aktif = _currentIndex == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: aktif ? 18 : 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: aktif ? warnaLime : Colors.white54,
                        ),
                      );
                    }),
                  ),
                ),

              // Panah kanan
              if (galeriGambar.length > 1 &&
                  _currentIndex < galeriGambar.length - 1)
                Positioned(
                  right: 10,
                  child: IconButton(
                    icon: const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_forward_ios_rounded,
                          size: 14, color: warnaHitam),
                    ),
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ),

              // Panah kiri
              if (galeriGambar.length > 1 && _currentIndex > 0)
                Positioned(
                  left: 10,
                  child: IconButton(
                    icon: const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back_ios_new_rounded,
                          size: 14, color: warnaHitam),
                    ),
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
        // Selotip di tengah atas bingkai
        const Positioned(
          top: -11,
          left: 0,
          right: 0,
          child: Center(child: Selotip(sudut: -0.04, warna: warnaLilac)),
        ),
      ],
    );
  }

  // ==========================================================================
  // KARTU INFO KARYA + TOMBOL FAVORIT
  // ==========================================================================
  Widget _buatBagianInfo(Sketsa sketsa) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: warnaHitam, width: 1.3),
        boxShadow: const [
          BoxShadow(color: warnaHitam, offset: Offset(4, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            sketsa.judul,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          const GarisCoretan(lebar: 90, warna: warnaPink),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _pillTag(Icons.brush_outlined, '#${sketsa.alat.toLowerCase()}',
                  isHighlight: true),
              _pillTag(Icons.calendar_today_rounded, sketsa.tahun,
                  isHighlight: false),
              const Stiker(
                teks: 'handmade',
                ikon: Icons.gesture,
                warna: warnaLilac,
                sudut: 0.05,
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'story behind the sketch',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sketsa.deskripsi,
            style: const TextStyle(
              fontSize: 15,
              height: 1.55,
              color: warnaHitam,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ValueListenableBuilder<List<int>>(
              valueListenable: daftarFavorit,
              builder: (context, favorit, child) {
                final suka = favorit.contains(widget.nomor);
                return ElevatedButton.icon(
                  onPressed: () => ubahFavorit(widget.nomor),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: suka ? warnaPink : warnaLime,
                    foregroundColor: suka ? Colors.white : warnaHitam,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: const BorderSide(color: warnaHitam, width: 1.5),
                    ),
                  ),
                  icon: Icon(
                    suka
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 20,
                  ),
                  label: Text(
                    suka ? 'saved in faves ♥' : 'save to faves',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillTag(IconData icon, String text, {required bool isHighlight}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isHighlight ? warnaLime : const Color(0xFFF3F3EF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: warnaHitam, width: 1.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: warnaHitam),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: warnaHitam,
            ),
          ),
        ],
      ),
    );
  }
}
