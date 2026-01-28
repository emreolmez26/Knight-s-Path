import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class MapBackground extends StatelessWidget {
  const MapBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bgGradientStart,
            AppColors.bgGradientEnd,
          ],
        ),
      ),
    );
  }
}