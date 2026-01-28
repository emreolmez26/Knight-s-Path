// lib/core/logic/game_engine.dart

class GameEngine {
  /// Atın L hareketi yapıp yapmadığını kontrol eder.
  /// [gridSize]: Tahta boyutu (örn: 8)
  /// [current]: Şu anki konum (index)
  /// [target]: Gitmek istenen konum (index)
  static bool isValidMove(int current, int target, int gridSize) {
    // Matematiksel hesaplama
    int currentRow = current ~/ gridSize;
    int currentCol = current % gridSize;
    
    int targetRow = target ~/ gridSize;
    int targetCol = target % gridSize;

    // Mutlak farkları al
    int rowDiff = (currentRow - targetRow).abs();
    int colDiff = (currentCol - targetCol).abs();

    // Kural: (2 dikey, 1 yatay) VEYA (1 dikey, 2 yatay)
    return (rowDiff == 2 && colDiff == 1) || (rowDiff == 1 && colDiff == 2);
  }

  /// Oyun bitti mi kontrolü (Örn: Hamle kalmadıysa)
  static bool isGameOver(int movesLeft) {
    return movesLeft <= 0;
  }

  /// Hedef kare daha önce ziyaret edilmiş mi?
  static bool isSquareVisited(List<int> history, int target) {
    return history.contains(target);
  }
}