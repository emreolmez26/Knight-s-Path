class GameEngine {
  /// Atın L hareketi yapıp yapmadığını kontrol eder.
  static bool isValidMove(int current, int target, int gridSize) {
    int currentRow = current ~/ gridSize;
    int currentCol = current % gridSize;
    
    int targetRow = target ~/ gridSize;
    int targetCol = target % gridSize;

    int rowDiff = (currentRow - targetRow).abs();
    int colDiff = (currentCol - targetCol).abs();

    return (rowDiff == 2 && colDiff == 1) || (rowDiff == 1 && colDiff == 2);
  }

  /// Oyun bitti mi?
  static bool isGameOver(int movesLeft) {
    return movesLeft <= 0;
  }

  /// Kare ziyaret edilmiş mi?
  static bool isSquareVisited(List<int> history, int target) {
    return history.contains(target);
  }

  /// Hedefe varıldı mı?
  static bool isTargetReached(int currentPosition, int targetPosition) {
    return currentPosition == targetPosition;
  }

  /// --- YENİ EKLENEN: GİDİLEBİLECEK TÜM KARELERİ BUL ---
  static List<int> getPossibleMoves(int currentPosition, int gridSize, List<int> visited) {
    List<int> moves = [];
    int totalSquares = gridSize * gridSize;

    // Tüm tahtayı tara
    for (int i = 0; i < totalSquares; i++) {
      // 1. Oraya daha önce gidilmemiş olmalı
      if (visited.contains(i)) continue;

      // 2. L hareketi kuralına uymalı
      if (isValidMove(currentPosition, i, gridSize)) {
        moves.add(i);
      }
    }
    return moves;
  }
}