import 'package:material_ui/material_ui.dart';
import 'data_sketsa.dart'; // untuk membaca fotoMemori (foto hasil tombol plus)

// ============================================================================
// WIDGET PENAMPIL GAMBAR ASET (GAMBAR SKETSA)
// ============================================================================
// Membungkus 'Image.asset' dan menangani gambar yang gagal dimuat.
// Tambahan: kalau ekstensi di data salah (misalnya data menulis .jpg padahal
// file aslinya .png, atau sebaliknya), widget ini otomatis mencoba ekstensi satunya.
class GambarSketsa extends StatelessWidget {
  final String path; // contoh: 'images/sketsa1.jpg'
  final BoxFit fit;

  const GambarSketsa({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
  });

  // Menukar ekstensi .jpg <-> .png sebagai cadangan
  String? _pathAlternatif() {
    final huruf = path.toLowerCase();
    if (huruf.endsWith('.jpg')) {
      return '${path.substring(0, path.length - 4)}.png';
    }
    if (huruf.endsWith('.png')) {
      return '${path.substring(0, path.length - 4)}.jpg';
    }
    return null;
  }

  // Kotak abu-abu penanda gambar tidak ditemukan
  Widget _kotakGagal() {
    return Container(
      color: const Color(0xFFEBEBEB),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported_outlined, size: 36, color: Colors.grey),
          SizedBox(height: 4),
          Text('Gagal memuat', style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Foto yang ditambahkan lewat tombol plus disimpan di memori (bukan di folder images).
    if (path.startsWith('upload:')) {
      final data = fotoMemori[path];
      if (data == null) return _kotakGagal();
      return Image.memory(
        data,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
      );
    }

    return Image.asset(
      path,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        final cadangan = _pathAlternatif();
        if (cadangan == null) return _kotakGagal();

        // Coba ekstensi satunya; kalau tetap gagal baru tampilkan kotak abu-abu
        return Image.asset(
          cadangan,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (context, error, stackTrace) => _kotakGagal(),
        );
      },
    );
  }
}
