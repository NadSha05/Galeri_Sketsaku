import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'dekorasi.dart';
import 'halaman_utama.dart';

void main() {
  runApp(const GaleriSketsaApp());
}

// Agar carousel dan daftar bisa digeser dengan mouse/trackpad di Chrome
class PerilakuScrollWeb extends MaterialScrollBehavior {
  const PerilakuScrollWeb();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class GaleriSketsaApp extends StatelessWidget {
  const GaleriSketsaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sketsaku ✨',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const PerilakuScrollWeb(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaHitam,
          primary: warnaHitam,
          secondary: warnaLime,
          surface: warnaKertas,
        ),
        scaffoldBackgroundColor: warnaKertas,
        appBarTheme: const AppBarTheme(
          backgroundColor: warnaKertas,
          foregroundColor: warnaHitam,
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFFE5E5E0), width: 1.2),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: warnaHitam,
          contentTextStyle: const TextStyle(
            color: warnaLime,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const HalamanUtama(),
    );
  }
}
