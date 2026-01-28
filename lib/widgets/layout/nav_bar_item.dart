// Dosya: lib/widgets/layout/nav_bar_item.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavBarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // İkon Kutusu
          AnimatedContainer( // Renk değişimi yumuşak olsun diye
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.navSelected : Colors.transparent, // Seçiliyse Yeşil
              borderRadius: BorderRadius.circular(12),
              border: isSelected ? null : Border.all(color: Colors.grey.shade300, width: 2), // Seçili değilse çerçeve
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.navIconUnselected,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          // Alt Yazı
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected ? AppColors.textDark : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}