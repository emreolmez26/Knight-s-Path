import 'package:flutter/material.dart';
import '../../core/data/level_data.dart';
import '../../screens/game_screen.dart'; // <--- BURASI ÖNEMLİ: Oyun ekranını tanıttık
import 'level_node.dart';

class LevelLayer extends StatelessWidget {
  const LevelLayer({super.key});

  @override
  Widget build(BuildContext context) {
    // Veriyi çek
    final levels = LevelRepository.getLevels();
    final size = MediaQuery.of(context).size;

    return Stack(
      children: levels.map((levelInfo) {
        
        return Positioned(
          // Koordinat hesaplama (Yüzdelik * Ekran Boyutu)
          left: size.width * levelInfo.position.dx,
          top: size.height * levelInfo.position.dy,
          
          child: LevelNode(
            level: levelInfo.id,
            status: levelInfo.status,
            stars: levelInfo.stars,
            onTap: () {
              // --- NAVİGASYON KODU ---
              // Tıklanınca GameScreen sayfasına git!
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GameScreen(levelId: levelInfo.id),
                ),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}
