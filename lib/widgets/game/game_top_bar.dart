import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class GameTopBar extends StatelessWidget {
  final int level;
  final int movesLeft;
  final VoidCallback? onClose; // Kapatınca ne olsun?

  const GameTopBar({
    super.key,
    required this.level,
    required this.movesLeft,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. GERİ BUTONU (Yuvarlak beyaz)
          _buildCircleBtn(
            icon: Icons.arrow_back,
            color: Colors.white,
            iconColor: AppColors.textDark,
            onTap: () => Navigator.pop(context),
          ),

          // 2. ORTA BİLGİ KUTUSU (Gri, köseleri yuvarlak)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.gameInfoBg, // Gri renk
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Level $level",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  "Moves Left: $movesLeft",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800, // Daha kalın
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),

          // 3. KAPAT BUTONU (Kırmızı yuvarlak)
          _buildCircleBtn(
            icon: Icons.close,
            color: AppColors.closeRed,
            iconColor: Colors.white,
            onTap: onClose,
          ),
        ],
      ),
    );
  }

  // Tekrar eden yuvarlak buton kodu (DRY Prensibi)
  Widget _buildCircleBtn({
    required IconData icon,
    required Color color,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: iconColor, size: 28),
      ),
    );
  }
}