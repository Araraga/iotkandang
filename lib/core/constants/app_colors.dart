import 'package:flutter/material.dart';

class AppColors {
  // --- [PERUBAHAN] Warna Tema Utama (Hijau) ---

  /// Warna primer untuk tombol, ikon, dan aksen.
  static const Color primary = Colors.green; // Diubah dari Teal ke Green

  /// Warna primer yang lebih terang (misal untuk highlight).
  static const Color primaryLight = Colors.lightGreenAccent; // Diubah dari TealAccent

  // --- [PERUBAHAN] Warna Latar Belakang (Light Mode) ---

  /// Latar belakang utama aplikasi (putih gading/off-white).
  static const Color background = Color(0xFFF5F5F5); // Diubah dari #121212

  /// Latar belakang untuk kartu, dialog, dan app bar.
  static const Color card = Color(0xFFFFFFFF); // Diubah dari #1E1E1E

  // --- [PERUBAHAN] Warna Teks (Light Mode) ---

  /// Teks utama (hampir hitam).
  static const Color textPrimary = Color(0xFF212121); // Diubah dari #E0E0E0

  /// Teks sekunder (abu-abu tua).
  static const Color textSecondary = Color(0xFF757575); // Diubah dari #9E9E9E

  // --- Warna Status Sensor (Tetap Sama) ---

  /// Warna untuk status 'Bagus' atau 'Aman'.
  static const Color statusGood = Color(0xFF4CAF50); // Hijau

  /// Warna untuk status 'Peringatan' atau 'Sedang'.
  static const Color statusWarning = Color(0xFFFFC107); // Kuning

  /// Warna untuk status 'Bahaya' atau 'Error'.
  static const Color statusDanger = Color(0xFFF44336); // Merah
}