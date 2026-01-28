// Dosya: lib/widgets/layout/top_status_bar.dart
import 'package:flutter/material.dart';
import 'top_stat_pill.dart'; // Az önce yazdığımız dosya
import '../../core/theme/app_colors.dart';

class TopStatusBar extends StatelessWidget {
  const TopStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea( // Çentik (Notch) altında kalsın diye
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Biri sağa biri sola
          children: const [
            // Can Göstergesi
            TopStatPill(
              icon: Icons.favorite, 
              value: "5/5", 
              iconColor: AppColors.heartRed
            ),
            
            // Altın Göstergesi
            TopStatPill(
              icon: Icons.monetization_on, // Veya Icons.circle
              value: "120", 
              iconColor: AppColors.coinGold
            ),
          ],
        ),
      ),
    );
  }
}