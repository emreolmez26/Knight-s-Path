import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class GameBottomBar extends StatelessWidget {
  const GameBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
      child: Row(
        children: [
          // UNDO BUTONU (Geri Al)
          Expanded(
            child: _GameButton(
              label: "Undo",
              icon: Icons.arrow_back,
              bgColor: AppColors.undoYellow,
              shadowColor: AppColors.undoShadow,
              onTap: () { print("Undo tıklandı"); },
            ),
          ),
          
          const SizedBox(width: 20), // Aradaki boşluk

          // HINT BUTONU (İpucu)
          Expanded(
            child: _GameButton(
              label: "Hint",
              icon: Icons.lightbulb_outline,
              bgColor: AppColors.hintGreen,
              shadowColor: AppColors.hintShadow,
              onTap: () { print("Hint tıklandı"); },
            ),
          ),
        ],
      ),
    );
  }
}

// Özel 3D Buton Tasarımı
class _GameButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color shadowColor;
  final VoidCallback onTap;

  const _GameButton({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.shadowColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            // 3D Efekti veren sert gölge
            BoxShadow(
              color: shadowColor,
              offset: const Offset(0, 4), // Aşağı doğru gölge
              blurRadius: 0, // Bulanıklık yok
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 26),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}