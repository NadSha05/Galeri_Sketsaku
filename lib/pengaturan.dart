// ============================================================================
// PENGATURAN MODE PEMILIK
// ----------------------------------------------------------------------------
// modePemilik = true  -> tombol "+ add sketch" ADA (hanya untuk kamu, di komputermu)
// modePemilik = false -> tombol "+ add sketch" TIDAK ADA (versi untuk pengunjung)
//
// Nilainya diatur lewat perintah, bukan lewat kode, jadi versi yang
// dipublikasikan otomatis aman:
//
//   Untuk kamu (bisa tambah karya) : flutter run -d chrome --dart-define=PEMILIK=true
//   Untuk pengunjung (hanya lihat) : flutter build web --release
//                                    (tanpa --dart-define, otomatis false)
// ============================================================================
const bool modePemilik = bool.fromEnvironment('PEMILIK', defaultValue: false);