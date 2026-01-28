import 'package:flutter/material.dart';
import '../../widgets/map/level_node.dart'; // LevelStatus için

class LevelInfo {
  final int id;
  final LevelStatus status;
  final int stars;
  final Offset position; // (x, y) yüzdeliği

  LevelInfo({
    required this.id,
    required this.status,
    this.stars = 0,
    required this.position,
  });
}

class LevelRepository {
  static List<LevelInfo> getLevels() {
    return [
      // LEVEL 1: Biraz daha yukarı aldık
      LevelInfo(
        id: 1, 
        status: LevelStatus.completed, 
        stars: 3, 
        // Eski: (0.22, 0.88) 
        // Yeni: Y (Dikey) 0.80 yaptık (Yukarı çıktı)
        //       X (Yatay) 0.25 yaptık (Yolun ortasına hizaladık)
        position: const Offset(0.25, 0.80) 
      ),
      
      // LEVEL 2: Biraz daha sola aldık
      LevelInfo(
        id: 2, 
        status: LevelStatus.completed, 
        stars: 2, 
        // Eski: (0.65, 0.68)
        // Yeni: X (Yatay) 0.58 yaptık (Sola kaydı)
        position: const Offset(0.58, 0.68)
      ),

      // LEVEL 3: (Aynı kaldı)
      LevelInfo(
        id: 3, 
        status: LevelStatus.active, 
        stars: 0, 
        position: const Offset(0.50, 0.48)
      ),

      // LEVEL 4: (Aynı kaldı)
      LevelInfo(
        id: 4, 
        status: LevelStatus.locked, 
        position: const Offset(0.30, 0.28)
      ),

      // LEVEL 5: (Aynı kaldı)
      LevelInfo(
        id: 5, 
        status: LevelStatus.locked, 
        position: const Offset(0.25, 0.10)
      ),
    ];
  }
}