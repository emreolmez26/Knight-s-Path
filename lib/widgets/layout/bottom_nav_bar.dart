// Dosya: lib/widgets/layout/bottom_nav_bar.dart
import 'package:flutter/material.dart';
import 'nav_bar_item.dart';
import '../../core/theme/app_colors.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Ekranın altına yapışık değil, havada duruyor (Floating)
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 30), 
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.navBarBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround, // Eşit aralıklarla diz
        children: [
          NavBarItem(
            icon: Icons.map_outlined, 
            label: "Map", 
            isSelected: true, // Şimdilik sadece bu seçili
            onTap: () {},
          ),
          NavBarItem(
            icon: Icons.shopping_bag_outlined, 
            label: "Shop", 
            isSelected: false, 
            onTap: () {},
          ),
          NavBarItem(
            icon: Icons.flag_outlined, 
            label: "Rank", 
            isSelected: false, 
            onTap: () {},
          ),
          NavBarItem(
            icon: Icons.settings_outlined, 
            label: "Settings", 
            isSelected: false, 
            onTap: () {},
          ),
        ],
      ),
    );
  }
}