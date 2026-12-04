import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart'; // paket untuk memilih foto dari perangkat
import 'data_sketsa.dart';
import 'dekorasi.dart';

// ============================================================================
// FORM TAMBAH KARYA (dibuka dari tombol plus +)
// Pengguna mengisi judul, alat, tahun, deskripsi, lalu memilih satu atau
// beberapa foto. Setelah "simpan", karya langsung muncul di galeri.
// ============================================================================

// Fungsi singkat untuk membuka form sebagai kotak dialog.
void bukaFormTambah(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => const FormTambahSketsa(),
  );
}

class FormTambahSketsa extends StatefulWidget {
  const FormTambahSketsa({super.key});

  @override
  State<FormTambahSketsa> createState() => _FormTambahSketsaState();
}

class _FormTambahSketsaState extends State<FormTambahSketsa> {
  // Pengendali kolom isian: untuk membaca teks yang diketik pengguna.
  final TextEditingController _judul = TextEditingController();
  final TextEditingController _tahun = TextEditingController(text: '2026');
  final TextEditingController _deskripsi = TextEditingController();

  String _alat = daftarAlat.first; // alat yang dipilih (awalnya Pensil)
  final List<Uint8List> _foto = []; // foto yang sudah dipilih
  String? _pesanError; // pesan jika isian belum lengkap

  @override
  void dispose() {
    _judul.dispose();
    _tahun.dispose();
    _deskripsi.dispose();
    super.dispose();
  }

  // Membuka pemilih foto, lalu menyimpan foto yang dipilih ke daftar _foto.
  Future<void> _pilihFoto() async {
    final picker = ImagePicker();
    final daftarFile = await picker.pickMultiImage(); // boleh pilih banyak foto
    for (final file in daftarFile) {
      final data = await file.readAsBytes(); // baca isi foto
      _foto.add(data);
    }
    if (!mounted) return;
    setState(() {
      _pesanError = null;
    });
  }

  // Memeriksa isian, lalu menyimpan karya baru.
  void _simpan() {
    if (_judul.text.trim().isEmpty) {
      setState(() => _pesanError = 'Judul belum diisi');
      return;
    }
    if (_foto.isEmpty) {
      setState(() => _pesanError = 'Pilih minimal 1 foto');
      return;
    }

    // Simpan setiap foto ke memori, dan kumpulkan kuncinya.
    final List<String> kunciFoto = [];
    for (final data in _foto) {
      kunciFoto.add(simpanFotoMemori(data));
    }

    // Tambahkan karya baru ke daftar.
    tambahKarya(
      Sketsa(
        judul: _judul.text.trim(),
        alat: _alat,
        tahun: _tahun.text.trim().isEmpty ? '2026' : _tahun.text.trim(),
        deskripsi: _deskripsi.text.trim().isEmpty
            ? 'Karya baru.'
            : _deskripsi.text.trim(),
        daftarGambar: kunciFoto,
      ),
    );

    final pesan = ScaffoldMessenger.of(context);
    Navigator.pop(context); // tutup form
    pesan.showSnackBar(
      const SnackBar(content: Text('karya baru ditambahkan ✨')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: warnaHitam, width: 1.5),
      ),
      title: const Text(
        'add new sketch',
        style: TextStyle(fontWeight: FontWeight.w900),
      ),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- JUDUL ----------------
              TextField(
                controller: _judul,
                decoration: const InputDecoration(
                  labelText: 'Judul karya',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),

              // ---------------- ALAT (PILIHAN) ----------------
              const Text('Alat gambar',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: daftarAlat.map((alat) {
                  return ChoiceChip(
                    label: Text(alat),
                    selected: _alat == alat,
                    selectedColor: warnaLime,
                    onSelected: (pilih) {
                      setState(() => _alat = alat);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // ---------------- TAHUN ----------------
              TextField(
                controller: _tahun,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),

              // ---------------- DESKRIPSI ----------------
              TextField(
                controller: _deskripsi,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi singkat',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),

              // ---------------- FOTO ----------------
              OutlinedButton.icon(
                onPressed: _pilihFoto,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: Text(_foto.isEmpty
                    ? 'Pilih foto'
                    : 'Tambah foto lagi (${_foto.length} dipilih)'),
              ),
              const SizedBox(height: 10),

              // Pratinjau foto yang dipilih. Tekan foto untuk menghapusnya.
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (int i = 0; i < _foto.length; i++)
                    GestureDetector(
                      onTap: () => setState(() => _foto.removeAt(i)),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.memory(
                              _foto[i],
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const Positioned(
                            top: 2,
                            right: 2,
                            child: CircleAvatar(
                              radius: 9,
                              backgroundColor: warnaHitam,
                              child: Icon(Icons.close,
                                  size: 12, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),

              // Pesan jika ada isian yang belum lengkap.
              if (_pesanError != null) ...[
                const SizedBox(height: 10),
                Text(
                  _pesanError!,
                  style: const TextStyle(
                      color: warnaPink, fontWeight: FontWeight.w700),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('batal'),
        ),
        FilledButton(
          onPressed: _simpan,
          style: FilledButton.styleFrom(
            backgroundColor: warnaHitam,
            foregroundColor: warnaLime,
          ),
          child: const Text('simpan'),
        ),
      ],
    );
  }
}