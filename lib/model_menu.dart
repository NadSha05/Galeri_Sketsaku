// Data menu kopi: setiap menu punya nama dan harga
class MenuKopi {
  final String nama;
  final int harga;

  const MenuKopi(this.nama, this.harga);
}

// Daftar menu yang dijual
const List<MenuKopi> daftarMenu = [
  MenuKopi('Espresso', 15000),
  MenuKopi('Cappuccino', 22000),
  MenuKopi('Latte', 24000),
  MenuKopi('Es Kopi Susu', 18000),
];

// Mengubah angka 15000 menjadi tulisan "Rp 15.000"
String formatRupiah(int angka) {
  String teks = angka.toString();
  String hasil = '';
  int hitung = 0;

  // baca angka dari belakang, beri titik tiap 3 digit
  for (int i = teks.length - 1; i >= 0; i--) {
    hasil = teks[i] + hasil;
    hitung++;
    if (hitung % 3 == 0 && i != 0) {
      hasil = '.$hasil';
    }
  }
  return 'Rp $hasil';
}
