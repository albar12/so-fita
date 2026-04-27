import 'package:flutter/material.dart';

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double width = size.width;
    double height = size.height;

    // Mulai dari kiri atas
    path.moveTo(
      0,
      35,
    ); // Memulai lebih rendah untuk efek gelombang yang lebih tinggi

    path.quadraticBezierTo(
      width * 0.25,
      -10, // Naik lebih tinggi dari batas container
      width * 0.5,
      63,
    ); // Turun kembali ke titik tengah

    path.quadraticBezierTo(
      width * 0.75,
      150, // Turun lebih dalam untuk efek lebih dramatis
      width,
      80,
    ); // Naik kembali ke kanan

    path.lineTo(width, height); // Turun ke bawah
    path.lineTo(0, height); // Ke kiri bawah
    path.close(); // Tutup path

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
