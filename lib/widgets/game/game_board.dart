import 'package:flutter/material.dart';

class GameBoard extends StatelessWidget {
  final int gridSize;
  final int knightPosition;
  
  // --- YENİ EKLENEN MANTIK PARAMETRELERİ ---
  final List<int> visitedSquares; // Gidilen yerlerin listesi
  final Function(int) onSquareTap; // Tıklama fonksiyonu

  const GameBoard({
    super.key,
    this.gridSize = 8,
    this.knightPosition = 63,
    required this.visitedSquares, // Zorunlu
    required this.onSquareTap,    // Zorunlu
  });

  @override
  Widget build(BuildContext context) {
    final double boardSize = MediaQuery.of(context).size.width - 24;

    return Container(
      width: boardSize,
      height: boardSize,
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.45),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: gridSize * gridSize,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridSize,
            mainAxisSpacing: 0,
            crossAxisSpacing: 0,
          ),
          itemBuilder: (context, index) {
            return _buildTile(index);
          },
        ),
      ),
    );
  }

  Widget _buildTile(int index) {
    final int row = index ~/ gridSize;
    final int col = index % gridSize;
    final bool isLight = (row + col) % 2 == 0;

    // Bu kare daha önce ziyaret edildi mi? (Atın şu an olduğu yer hariç)
    final bool isVisited = visitedSquares.contains(index) && index != knightPosition;

    return GestureDetector(
      // TIKLAMA ÖZELLİĞİ BURADA
      onTap: () => onSquareTap(index),
      
      child: Stack(
        clipBehavior: Clip.none, // SENİN AYARIN: At taşsın diye
        children: [
          /// 1. TILE (ZEMİN)
          Positioned.fill(
            child: Image.asset(
              isLight
                  ? 'assets/images/cimen2.png'
                  : 'assets/images/odun2.png',
              fit: BoxFit.cover,
            ),
          ),

          /// 2. ZİYARET EDİLDİ EFEKTİ (KARARTMA)
          if (isVisited)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.5), // %50 siyah perde
              ),
            ),

          /// 3. KNIGHT (SENİN AYARLARINLA)
          if (index == knightPosition)
            Positioned(
              left: -10,   // Senin ayarın
              right: -10,  // Senin ayarın
              top: -20,    // Senin ayarın
              bottom: -4,  // Senin ayarın
              child: Image.asset(
                'assets/images/at2.png',
                fit: BoxFit.contain,
              ),
            ),
        ],
      ),
    );
  }
}