import 'package:flutter/material.dart';

class AppColors {
  // --- Ana Arka Plan (Gradient) ---
  static const Color bgGradientStart = Color(0xFF003B35); // Üst Kısım (Koyu)
  static const Color bgGradientEnd = Color(0xFF008779);   // Alt Kısım (Açık)

  // --- Yol Rengi ---
  static const Color path = Color(0xFFAC7F5E); 

  // --- Level Butonları ---
  static const Color lockedBg = Color(0xFF546E7A);
  static const Color lockedIcon = Colors.white54;
  
  static const Color activeBg = Color(0xFF42A5F5);
  static const Color activeShadow = Color(0xFF1565C0);
  
  static const Color completedBg = Color(0xFFFFC107);
  static const Color completedShadow = Color(0xFFFFA000);

  // --- UI Elemanları ---
  static const Color pillBackground = Colors.white;
  static const Color textDark2 = Color(0xFF37474F);
  static const Color coinGold = Color(0xFFFFB300);
  static const Color navBarSelected = Color(0xFF00BFA5); 
  // UI Renkleri
  static const Color uiWhite = Colors.white;
  static const Color textDark = Color(0xFF263238); // Koyu gri metin
  
  // Kalp ve Altın
  static const Color heartRed = Color(0xFFFF5252);   // Canlı Kırmızı
  static const Color coinGold2 = Color(0xFFFFC107);   // Altın Sarısı
  static const Color plusGreen = Color(0xFF00BFA5);  // Artı butonundaki yeşil

  // Alt Menü
  static const Color navBarBg = Colors.white;
  static const Color navSelected = Color(0xFF00BFA5); // Seçili buton (Yeşil)
  static const Color navUnselected = Color(0xFFECEFF1); // Seçili olmayan (Gri)
  static const Color navIconUnselected = Color(0xFF546E7A); // Gri ikon rengi

  // Üst Panel
  static const Color gameInfoBg = Color(0xFFCFD8DC); // "Moves Left" kutusunun gri rengi
  static const Color closeRed = Color(0xFFEF5350);   // Kapatma butonu kırmızısı

  // Alt Butonlar
  static const Color undoYellow = Color(0xFFFFC107); // Undo sarısı
  static const Color hintGreen = Color(0xFF26A69A);  // Hint yeşili (Teal tonu)
  
  // Buton Gölgeleri (3D efekti için koyu tonlar)
  static const Color undoShadow = Color(0xFFFFA000);
  static const Color hintShadow = Color(0xFF00897B);
}