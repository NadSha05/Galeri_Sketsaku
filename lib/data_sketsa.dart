// Mengimpor library dasar Flutter yang menyediakan kelas 'ValueNotifier'
// untuk manajemen state sederhana (digunakan pada fitur daftar favorit).
import 'package:flutter/foundation.dart';

// ============================================================================
// 1. KELAS MODEL DATA (SKETSA)
// ============================================================================
// Kelas ini berfungsi sebagai cetakan (blueprint) untuk setiap data karya seni.
// Menggunakan List<String> pada 'daftarGambar' agar satu karya bisa menampung
// lebih dari satu foto (mendukung fitur geser / carousel di tampilan UI).
class Sketsa {
  final String judul;              // Judul utama karya sketsa
  final String alat;               // Media/alat gambar yang digunakan (Pensil, Arang, Pena, Spidol)
  final String tahun;              // Tahun pembuatan karya
  final String deskripsi;          // Cerita atau makna singkat di balik karya
  final List<String> daftarGambar; // Daftar path/lokasi file gambar aset (bisa 1 atau lebih)

  // Constructor dengan parameter wajib (required) dan bersifat 'const'
  // agar data lebih hemat memori dan optimal saat dirender oleh Flutter.
  const Sketsa({
    required this.judul,
    required this.alat,
    required this.tahun,
    required this.deskripsi,
    required this.daftarGambar,
  });
}

// ============================================================================
// 2. KATEGORI ALAT GAMBAR (FILTER)
// ============================================================================
// Daftar kategori alat yang dapat digunakan untuk tombol filter pada halaman galeri.
const List<String> daftarAlat = ['Pensil', 'Arang', 'Pena', 'Spidol'];

// ============================================================================
// 3. DATABASE KARYA SKETSA (TOTAL 25 FILE GAMBAR -> 18 ENTRI KARYA)
// ============================================================================
// Menyimpan seluruh data karya. Beberapa file gambar yang merupakan seri atau
// sudut pandang berbeda dari objek yang sama digabungkan dalam satu 'daftarGambar'.
// 'final' (bukan 'const') agar daftar ini BISA ditambah lewat tombol plus (+).
final List<Sketsa> daftarSketsa = [
  // Karya 1: Sketsa mata tunggal dengan arsiran lembut
  Sketsa(
    judul: 'Tatapan Pertama',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Eksplorasi jiwa melalui goresan lembut pensil yang merajut keheningan.',
    daftarGambar: ['images/sketsa1.jpg'],
  ),

  // Karya 2: Objek buah ceri kembar dengan fokus pada pencahayaan/kilau
  Sketsa(
    judul: 'Kemanisan Kembar',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Sentuhan gradasi pensil yang menghidupkan kilau alami buah ceri.',
    daftarGambar: ['images/sketsa2.jpg'],
  ),

  // Karya 3: Studi mata dan alis menggunakan pensil grafit
  Sketsa(
    judul: 'Garis Pandang',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Dialog visual antara terang dan bayangan, merekam kedalaman ekspresi.',
    daftarGambar: ['images/sketsa3.jpg'],
  ),

  // Karya 4: Eksplorasi garis tegas menggunakan tinta pena
  Sketsa(
    judul: '1001 Wajah',
    alat: 'Pena',
    tahun: '2026',
    deskripsi: 'Jejak tinta pena yang menorehkan ragam emosi dalam garis tegas.',
    daftarGambar: ['images/sketsa4.jpg'],
  ),

  // Karya 5: Sketsa bergaya abstrak dan fragmentasi bentuk dengan pena
  Sketsa(
    judul: 'Labirin Jiwa',
    alat: 'Pena',
    tahun: '2026',
    deskripsi: 'Potret fragmentasi rasa dalam bentuk ekspresi abstrak.',
    daftarGambar: ['images/sketsa5.jpg'],
  ),

  // Karya 6: Sketsa sorot mata dengan arsiran gelap (Sudah diperbaiki agar sesuai gambar)
  Sketsa(
    judul: 'Liriknya Misterius',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Sorot mata penuh teka-teki lewat arsiran mendalam.',
    daftarGambar: ['images/sketsa6.jpg'],
  ),

  // Karya 7: Menggabungkan 2 foto objek buah manggis yang sama (sketsa7 & sketsa24)
  Sketsa(
    judul: 'Manisnya Tekstur',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Kehalusan tekstur buah manggis dalam dimensi gelap terang.',
    daftarGambar: ['images/sketsa7.jpg', 'images/sketsa24.png'],
  ),

  // Karya 8: Sketsa mata dengan kontras pekat menggunakan media arang (charcoal)
  Sketsa(
    judul: 'Kontras Semesta',
    alat: 'Arang',
    tahun: '2026',
    deskripsi: 'Kekuatan magis arang yang menciptakan kontras dramatis.',
    daftarGambar: ['images/sketsa8.jpg'],
  ),

  // Karya 9: Eksplorasi bayangan hitam-putih menggunakan arang
  Sketsa(
    judul: 'Bayang Monokrom',
    alat: 'Arang',
    tahun: '2026',
    deskripsi: 'Keanggunan bayangan objek dalam permainan media arang.',
    daftarGambar: ['images/sketsa9.jpg'],
  ),

  // Karya 10: Fokus pada detail pola iris dan bulu mata
  Sketsa(
    judul: 'Jendela Hati',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Detail rumit pada pola iris mata sebagai cerminan semesta batin.',
    daftarGambar: ['images/sketsa10.jpg'],
  ),

  // Karya 11: Menggabungkan 2 foto sketsa mata yang sama dari jarak berbeda (sketsa11 & sketsa22)
  Sketsa(
    judul: 'Catatan Pagi',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Pertemuan antara memori dan goresan spontan yang bernostalgia.',
    daftarGambar: ['images/sketsa11.jpg', 'images/sketsa22.png'],
  ),

  // Karya 12: Menggabungkan 2 foto sketsa dengan latar alat tulis di meja (sketsa12 & sketsa23)
  Sketsa(
    judul: 'Sisi Meja Kerja',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Rekaman suasana meja seni yang dipenuhi peralatan menggambar.',
    daftarGambar: ['images/sketsa12.jpg', 'images/sketsa23.png'],
  ),

  // Karya 13: Menggabungkan 2 foto sketsa mata dengan sudut kemiringan serupa (sketsa13 & sketsa21)
  Sketsa(
    judul: 'Refleksi Sunyi',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Studi anatomi yang dibalut keheningan dan ketenangan rasa.',
    daftarGambar: ['images/sketsa13.jpg', 'images/sketsa21.png'],
  ),

  // Karya 14: Menggabungkan 3 variasi foto dari sketsa mata yang sama (sketsa14, sketsa19, sketsa20)
  Sketsa(
    judul: 'Garis Tegas',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Proporsi dan struktur bentuk anatomi manusia.',
    daftarGambar: ['images/sketsa14.jpg', 'images/sketsa19.png', 'images/sketsa20.png'],
  ),

  // Karya 15: Sketsa mata dengan detail lipatan dan kerutan di sekitar kelopak
  Sketsa(
    judul: 'Garis Waktu',
    alat: 'Pensil',
    tahun: '2026',
    deskripsi: 'Setiap kerut garis sebagai peta perjalanan hidup penuh penghayatan.',
    daftarGambar: ['images/sketsa15.jpg'],
  ),

  // Karya 16: Menggabungkan sketsa16 dan sketsa25 dalam satu seri karya
  Sketsa(
    judul: 'Dua Sisi',
    alat: 'Pena',
    tahun: '2026',
    deskripsi: 'Eksperimen visual tentang dualitas manusia lewat goresan tinta.',
    daftarGambar: ['images/sketsa16.jpg', 'images/sketsa25.png'],
  ),

  // Karya 17: Sketsa komposisi wajah/mata dalam buku sketsa menggunakan pena
  Sketsa(
    judul: 'Simfoni Ekspresi',
    alat: 'Pena',
    tahun: '2026',
    deskripsi: 'Melodi visual tentang karakter dan dinamika jiwa.',
    daftarGambar: ['images/sketsa17.jpg'],
  ),

  // Karya 18: Sketsa mata dengan media spidol
  Sketsa(
    judul: 'Mata Yang Berbinar',
    alat: 'Spidol',
    tahun: '2026',
    deskripsi: 'Luapan kreativitas spontan melalui goresan tebal yang bertenaga.',
    daftarGambar: ['images/sketsa18.jpg'],
  ),
];

// ============================================================================
// 4. STATE MANAJEMEN GLOBAL (FITUR FAVORIT / LIKE)
// ============================================================================
// ValueNotifier menyimpan daftar indeks (urutan angka) karya yang disukai pengguna.
// Setiap kali nilainya berubah, widget yang mendengarkannya (ValueListenableBuilder)
// akan otomatis diperbarui di layar tanpa me-reload seluruh halaman.
final ValueNotifier<List<int>> daftarFavorit = ValueNotifier([]);

// Fungsi untuk menambah atau menghapus karya dari daftar favorit berdasarkan nomor indeksnya.
void ubahFavorit(int nomor) {
  // Membuat salinan list baru (immutability) agar ValueNotifier mendeteksi adanya perubahan data.
  final baru = List<int>.from(daftarFavorit.value);

  if (baru.contains(nomor)) {
    // Jika indeks karya sudah ada di daftar favorit, hapus (batalkan suka).
    baru.remove(nomor);
  } else {
    // Jika indeks karya belum ada, tambahkan ke daftar favorit (tandai suka).
    baru.add(nomor);
  }

  // Simpan list baru ke dalam ValueNotifier untuk memicu pembaruan tampilan UI.
  daftarFavorit.value = baru;
}

// ============================================================================
// 5. FITUR TAMBAH KARYA (TOMBOL PLUS +)
// ============================================================================
// Penanda perubahan data. Setiap kali ada karya baru, angka ini naik satu,
// sehingga halaman yang mendengarkannya (ValueListenableBuilder) ikut diperbarui.
final ValueNotifier<int> versiData = ValueNotifier(0);

// Tempat menyimpan foto yang dipilih lewat tombol plus.
// Kuncinya berupa teks 'upload:0', 'upload:1', dst; isinya data foto (bytes).
// GambarSketsa tahu cara menampilkan foto dengan kunci yang diawali 'upload:'.
final Map<String, Uint8List> fotoMemori = {};
int _nomorUpload = 0;

// Menyimpan satu foto ke fotoMemori, lalu mengembalikan kuncinya.
String simpanFotoMemori(Uint8List data) {
  final kunci = 'upload:$_nomorUpload';
  _nomorUpload++;
  fotoMemori[kunci] = data;
  return kunci;
}

// Menambahkan karya baru ke daftar, lalu memberi tahu halaman agar diperbarui.
void tambahKarya(Sketsa baru) {
  daftarSketsa.add(baru);
  versiData.value = versiData.value + 1;
}