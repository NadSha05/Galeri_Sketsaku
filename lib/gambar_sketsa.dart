import 'package:flutter/material.dart';

// Menampilkan foto sketsa dari folder assets.
// Kalau fotonya belum ada, ditampilkan kotak abu-abu sebagai pengganti.
class GambarSketsa extends StatelessWidget {
  final String path;
  final BoxFit fit;

  const GambarSketsa({super.key, required this.path, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xFFEEEEEE),
          child: const Center(
            child: Icon(Icons.image_outlined, size: 40, color: Colors.grey),
          ),
        );
      },
    );
  }
}
