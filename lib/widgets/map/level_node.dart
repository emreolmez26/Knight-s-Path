import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

// Level Durumları
enum LevelStatus { locked, active, completed }

class LevelNode extends StatelessWidget {
  final int level;
  final LevelStatus status;
  final int stars;
  final VoidCallback? onTap;

  const LevelNode({
    super.key,
    required this.level,
    required this.status,
    this.stars = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double size = status == LevelStatus.active ? 80 : 70;

    return GestureDetector(
      onTap: status == LevelStatus.locked ? null : onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // YILDIZLAR (Sadece tamamlanmışsa)
          if (status == LevelStatus.completed)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 18,
                    color: index < stars ? AppColors.coinGold : Colors.black26,
                  );
                }),
              ),
            ),

          // BUTON GÖVDESİ
          Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getBgColor(),
              boxShadow: [
                BoxShadow(
                  color: _getShadowColor(),
                  offset: const Offset(0, 6),
                  blurRadius: 0,
                ),
                if (status == LevelStatus.active)
                  BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    offset: const Offset(0, -2),
                    blurRadius: 10,
                  )
              ],
              border: status == LevelStatus.active
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
            child: status == LevelStatus.locked
                ? const Icon(Icons.lock, color: AppColors.lockedIcon, size: 28)
                : Text(
                    "$level",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          offset: Offset(1, 1),
                          blurRadius: 2,
                        )
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Color _getBgColor() {
    switch (status) {
      case LevelStatus.locked: return AppColors.lockedBg;
      case LevelStatus.active: return AppColors.activeBg;
      case LevelStatus.completed: return AppColors.completedBg;
    }
  }

  Color _getShadowColor() {
    switch (status) {
      case LevelStatus.locked: return Colors.black38;
      case LevelStatus.active: return AppColors.activeShadow;
      case LevelStatus.completed: return AppColors.completedShadow;
    }
  }
}