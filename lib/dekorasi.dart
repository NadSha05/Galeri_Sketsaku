import 'dart:ui' as ui;
import 'package:material_ui/material_ui.dart';

// ============================================================================
// PALET WARNA & ELEMEN DEKORASI BERGAYA SENI (KERTAS, SELOTIP, CORETAN)
// ============================================================================
const Color warnaHitam = Color(0xFF141414);
const Color warnaLime = Color(0xFFD8F852);
const Color warnaPink = Color(0xFFFF4D6D);
const Color warnaLilac = Color(0xFFC9B8FF);
const Color warnaKertas = Color(0xFFF8F8F6);

// Latar belakang kertas bertitik (seperti buku sketsa dot-grid)
class LatarKertas extends StatelessWidget {
  final Widget child;

  const LatarKertas({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _PolaTitik())),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _PolaTitik extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cat = Paint()
      ..color = const Color(0x22141414)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final titik = <Offset>[];
    for (double x = 16; x < size.width; x += 24) {
      for (double y = 16; y < size.height; y += 24) {
        titik.add(Offset(x, y));
      }
    }
    canvas.drawPoints(ui.PointMode.points, titik, cat);
  }

  @override
  bool shouldRepaint(covariant CustomPainter lama) => false;
}

// Garis bergelombang ala coretan spidol di bawah judul
class GarisCoretan extends StatelessWidget {
  final double lebar;
  final Color warna;

  const GarisCoretan({super.key, required this.lebar, required this.warna});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(lebar, 12),
      painter: _PainterCoretan(warna),
    );
  }
}

class _PainterCoretan extends CustomPainter {
  final Color warna;

  _PainterCoretan(this.warna);

  @override
  void paint(Canvas canvas, Size size) {
    const double langkah = 14;
    final garis = Path()..moveTo(0, size.height / 2);
    for (double x = 0; x < size.width; x += langkah) {
      garis.quadraticBezierTo(
          x + langkah / 4, 0, x + langkah / 2, size.height / 2);
      garis.quadraticBezierTo(
          x + langkah * 3 / 4, size.height, x + langkah, size.height / 2);
    }
    final cat = Paint()
      ..color = warna
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(garis, cat);
  }

  @override
  bool shouldRepaint(covariant _PainterCoretan lama) => lama.warna != warna;
}

// Potongan selotip kertas (washi tape) untuk menempel kartu
class Selotip extends StatelessWidget {
  final double sudut;
  final Color warna;

  const Selotip({super.key, required this.sudut, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: sudut,
      child: Container(
        width: 70,
        height: 22,
        decoration: BoxDecoration(
          color: warna.withValues(alpha: 0.88),
          border: Border.all(color: Colors.black12),
        ),
      ),
    );
  }
}

// Label stiker miring dengan bayangan tegas (gaya neo-brutalism)
class Stiker extends StatelessWidget {
  final String teks;
  final Color warna;
  final double sudut;
  final IconData? ikon;

  const Stiker({
    super.key,
    required this.teks,
    required this.warna,
    required this.sudut,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: sudut,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: warnaHitam, width: 1.4),
          boxShadow: const [BoxShadow(color: warnaHitam, offset: Offset(2, 2))],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (ikon != null) ...[
              Icon(ikon!, size: 14, color: warnaHitam),
              const SizedBox(width: 5),
            ],
            Text(
              teks,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: warnaHitam,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Pita teks berjalan (marquee) berwarna hitam dengan huruf hijau neon
class PitaTeks extends StatefulWidget {
  const PitaTeks({super.key});

  @override
  State<PitaTeks> createState() => _PitaTeksState();
}

class _PitaTeksState extends State<PitaTeks>
    with SingleTickerProviderStateMixin {
  static const double lebarSegmen = 340;
  late final AnimationController _kontrol;

  @override
  void initState() {
    super.initState();
    _kontrol =
        AnimationController(vsync: this, duration: const Duration(seconds: 14))
          ..repeat();
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      color: warnaHitam,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.centerLeft,
          minWidth: 0,
          maxWidth: double.infinity,
          child: AnimatedBuilder(
            animation: _kontrol,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(-_kontrol.value * lebarSegmen, 0),
                child: child,
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(14, (i) {
                return const SizedBox(
                  width: lebarSegmen,
                  child: Center(
                    child: Text(
                      '✎ sketch   ✦ draw   ✦ repeat',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        color: warnaLime,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
