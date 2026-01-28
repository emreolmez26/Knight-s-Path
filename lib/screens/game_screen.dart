import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/logic/game_engine.dart'; // <--- MOTORU İÇERİ ALDIK
import '../widgets/game/game_board.dart';
import '../widgets/game/game_top_bar.dart';
import '../widgets/game/game_bottom_bar.dart';

class GameScreen extends StatefulWidget {
  final int levelId;
  final int gridSize;

  const GameScreen({
    super.key, 
    required this.levelId, 
    this.gridSize = 8,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late int knightPosition;
  int movesLeft = 8;
  List<int> visitedSquares = [];

  @override
  void initState() {
    super.initState();
    // Başlangıç ayarı
    knightPosition = (widget.gridSize * widget.gridSize) - 1;
    visitedSquares.add(knightPosition);
  }

  // --- TIKLAMA OLAYI
void handleSquareClick(int targetIndex) {
    
    // 1. ÖNCE HAMLE HAKKI VAR MI BAKALIM
    // (Geri dönmek bile olsa, bir hamle maliyeti var, o yüzden hak lazım)
    if (GameEngine.isGameOver(movesLeft)) {
      print("Uyarı: Hamle hakkın bitti. Geri bile dönemezsin!");
      return;
    }

    // 2. STRATEJİK GERİ ÇEKİLME KONTROLÜ (Costly Undo)
    // Eğer kullanıcı geldiği kareye (bir önceki adıma) tıklıyorsa:
    if (visitedSquares.length > 1 && targetIndex == visitedSquares[visitedSquares.length - 2]) {
      setState(() {
        // Şu anki bulunduğumuz kareyi sil (Yolu temizle)
        visitedSquares.removeLast();
        
        // Atı bir önceki kareye koy
        knightPosition = targetIndex;
        
        // VE CEZAYI KES: Hamle hakkını azalt! (Undo'dan farkı bu)
        movesLeft--; 
      });
      return; // İşlem tamam, fonksiyondan çık
    }

    // 3. NORMAL KURAL: Gidilmiş yere gidilmez
    if (GameEngine.isSquareVisited(visitedSquares, targetIndex)) {
      print("Uyarı: Oraya zaten gittin.");
      return;
    }

    // 4. HAREKET GEÇERLİ Mİ? (L Çiziyor mu?)
    bool canMove = GameEngine.isValidMove(
      knightPosition, 
      targetIndex, 
      widget.gridSize
    );

    if (canMove) {
      setState(() {
        knightPosition = targetIndex;
        visitedSquares.add(targetIndex);
        movesLeft--;
      });
    } else {
      print("Hata: At sadece L şeklinde gider!");
    }
  }

  void undoMove() {
    if (visitedSquares.length > 1) {
      setState(() {
        visitedSquares.removeLast();
        knightPosition = visitedSquares.last;
        movesLeft++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.bgGradientStart, AppColors.bgGradientEnd],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              GameTopBar(
                level: widget.levelId,
                movesLeft: movesLeft,
                onClose: () => Navigator.pop(context),
              ),
              
              const Spacer(),
              
              Center(
                child: GameBoard(
                  gridSize: widget.gridSize,
                  knightPosition: knightPosition,
                  visitedSquares: visitedSquares,
                  onSquareTap: handleSquareClick, // Temiz fonksiyonu ver
                ),
              ),
              
              const Spacer(),
              
              GestureDetector(
                onTap: undoMove,
                child: const GameBottomBar(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}