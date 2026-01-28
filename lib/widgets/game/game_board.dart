import 'package:flutter/material.dart';

class GameBoard extends StatelessWidget {
  final int gridSize;
  final int knightPosition;
  final int targetPosition;
  final List<int> visitedSquares;
  
  // --- YENİ: GİDİLEBİLECEK YERLER LİSTESİ ---
  final List<int> possibleMoves; 
  
  final Function(int) onSquareTap;

  const GameBoard({
    super.key,
    this.gridSize = 8,
    this.knightPosition = 63,
    required this.targetPosition,
    required this.visitedSquares,
    required this.possibleMoves, // <--- Zorunlu
    required this.onSquareTap,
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

    final bool isVisited = visitedSquares.contains(index) && index != knightPosition;
    final bool isTarget = index == targetPosition;
    
    // BU KARE GİDİLEBİLİR BİR YER Mİ?
    final bool isPossibleMove = possibleMoves.contains(index);

    return GestureDetector(
      onTap: () => onSquareTap(index),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center, // Noktayı ortalamak için
        children: [
          /// 1. ZEMİN
          Positioned.fill(
            child: Image.asset(
              isTarget
                  ? 'assets/images/hedef.png'
                  : (isLight ? 'assets/images/cimen2.png' : 'assets/images/odun2.png'),
              fit: BoxFit.cover,
            ),
          ),

          /// 2. ZİYARET EDİLDİ (KARARTMA)
          if (isVisited && !isTarget)
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.5)),
            ),

          /// --- 3. YENİ: İPUCU NOKTASI (POSSIBLE MOVE DOT) ---
          /// Eğer buraya gidilebiliyorsa ve hedef değilse nokta koy
          if (isPossibleMove && !isTarget)
            Container(
              width: 16, // Noktanın boyutu
              height: 16,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5), // Yarı saydam beyaz
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 4)
                ]
              ),
            ),
            
          /// 3.1 HEDEFSE VE GİDİLEBİLİYORSA (Özel Efekt)
          /// Hedefin etrafında yanıp sönen bir halka veya parlama olabilir
          /// Şimdilik basitçe üzerine hafif yeşil perde çekelim
          if (isPossibleMove && isTarget)
             Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3), // Çerçeve
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

          /// 4. AT KARAKTERİ
          if (index == knightPosition)
            Positioned(
              left: -10,
              right: -10,
              top: -20,
              bottom: -4,
              child: Image.asset('assets/images/at2.png', fit: BoxFit.contain),
            ),
        ],
      ),
    );
  }
}