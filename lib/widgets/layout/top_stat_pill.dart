// Dosya: lib/widgets/layout/top_stat_pill.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class TopStatPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color iconColor;

  const TopStatPill({
    super.key,
    required this.icon,
    required this.value,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.uiWhite,
        borderRadius: BorderRadius.circular(30), // Tam yuvarlak köşeler
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Sol İkon (Kalp veya Altın)
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 8),
          
          // Değer Yazısı
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(width: 8),

          // Yeşil Artı Butonu
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: AppColors.plusGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 18),
          )
        ],
      ),
    );
  }
}