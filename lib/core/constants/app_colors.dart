import 'package:flutter/material.dart';

/// Palet warna yang dirancang khusus untuk kenyamanan membaca disleksia dewasa.
/// Menghindari kontras hitam-putih murni yang menyilaukan (visual stress / scotopic sensitivity).
class AppColors {
  // Latar belakang utama: Krem hangat lembut ramah mata (#FAF8F5 & #F2EDE4)
  // Menghindari putih polos #FFFFFF untuk latar belakang layar penuh agar nyaman di mata.
  static const Color background = Color(0xFFFAF8F5);
  static const Color backgroundWarm = Color(0xFFF2EDE4);
  static const Color surface = Color(0xFFFFFFFF); // Putih gading bersih untuk kartu
  static const Color surfaceWarm = Color(0xFFFAF8F5);
  static const Color surfaceTinted = Color(0xFFF2EDE4);

  // Teks: Abu gelap arang & abu netral (bukan hitam pekat #000000)
  static const Color textPrimary = Color(0xFF1E242B);
  static const Color textSecondary = Color(0xFF4A5568);
  static const Color textMuted = Color(0xFF718096);

  // Aksen utama aplikasi: Deep Calm Indigo (#2B4C7E)
  static const Color primary = Color(0xFF2B4C7E);
  static const Color primaryLight = Color(0xFFEFF4FA);
  static const Color primaryDark = Color(0xFF1B355A);

  // Warna Sekunder / Aksen: Warm Sage (#3D7A68) dan Soft Amber (#F59E0B)
  static const Color secondary = Color(0xFF3D7A68);
  static const Color warmSage = Color(0xFF3D7A68);
  static const Color softAmber = Color(0xFFF59E0B);

  // 3 Kartu Aksi Utama Bento - Pastel lembut & kontras ramah disleksia
  // 1. Kartu Kamera OCR (Pastel Hijau Sage)
  static const Color actionCameraBg = Color(0xFFFFFFFF);
  static const Color actionCameraBorder = Color(0xFFE8E2D5);
  static const Color actionCameraIcon = Color(0xFF3D7A68);
  static const Color actionCameraIconBg = Color(0xFFEBF6F0);

  // 2. Kartu Unggah Berkas/PDF (Pastel Biru Tenang)
  static const Color actionUploadBg = Color(0xFFFFFFFF);
  static const Color actionUploadBorder = Color(0xFFE8E2D5);
  static const Color actionUploadIcon = Color(0xFF2B4C7E);
  static const Color actionUploadIconBg = Color(0xFFEDF4FC);

  // 3. Kartu Tempel Teks (Pastel Oranye Hangat / Amber)
  static const Color actionPasteBg = Color(0xFFFFFFFF);
  static const Color actionPasteBorder = Color(0xFFE8E2D5);
  static const Color actionPasteIcon = Color(0xFFD97706);
  static const Color actionPasteIconBg = Color(0xFFFEF4E6);

  // Indikator Progres Baca
  static const Color progressTrack = Color(0xFFE8E2D5);
  static const Color progressFill = Color(0xFF3D7A68);
  static const Color progressComplete = Color(0xFF2B4C7E);

  // Penyorotan Kata Real-Time (Read-Along TTS) - Soft Amber & Warm Sage
  static const Color highlightWord = Color(0xFFFEF3C7); // Soft Amber lembut ramah disleksia
  static const Color highlightWordBorder = Color(0xFFF59E0B); // Soft Amber (#F59E0B)
  static const Color highlightWordText = Color(0xFF1E242B);

  // Status & Elemen UI
  static const Color border = Color(0xFFE8E2D5); // Border halus 1px #E8E2D5
  static const Color borderStrong = Color(0xFFCBD5E1);
  static const Color shadow = Color(0x0D1F2937); // Soft shadow (0x0D1F2937)
  static const Color error = Color(0xFFC53030);
  static const Color errorLight = Color(0xFFFED7D7);
  static const Color success = Color(0xFF3D7A68);

  // Tema Warna Aksesibilitas Khusus (Disleksia / Irlen Syndrome)
  static const Color themeCreamBg = Color(0xFFFAF8F5); // Krem hangat lembut
  static const Color themeCreamSurface = Color(0xFFFFFFFF); // Putih gading bersih
  static const Color themeCreamShading = Color(0xFFF2EDE4);
  static const Color themeCreamBorder = Color(0xFFE8E2D5);

  static const Color themePeachBg = Color(0xFFFEEFE3); // Peach hangat
  static const Color themePeachSurface = Color(0xFFFFF8F3);
  static const Color themePeachShading = Color(0xFFF7DFD0);
  static const Color themePeachBorder = Color(0xFFE8D0BF);
  static const Color themePeachText = Color(0xFF2E2620);

  static const Color themePastelBlueBg = Color(0xFFEBF3F8); // Pastel Blue teduh
  static const Color themePastelBlueSurface = Color(0xFFF4F8FA);
  static const Color themePastelBlueShading = Color(0xFFD8E5ED);
  static const Color themePastelBlueBorder = Color(0xFFCADAE3);
  static const Color themePastelBlueText = Color(0xFF1E252B);

  static const Color themeDarkBg = Color(0xFF1E1E1E); // Dark mode kontras lembut
  static const Color themeDarkSurface = Color(0xFF252525);
  static const Color themeDarkShading = Color(0xFF2C2C2C);
  static const Color themeDarkBorder = Color(0xFF383838);
  static const Color themeDarkText = Color(0xFFD4D4D4);

  // Pemenggalan Suku Kata Fonik Berwarna Alternatif
  static const Color phonicPrimary = Color(0xFF2B4C7E); // Biru fonik tenang
  static const Color phonicSecondary = Color(0xFF7C3AED); // Ungu fonik
  static const Color phonicTertiary = Color(0xFF3D7A68); // Warm sage fonik
}

