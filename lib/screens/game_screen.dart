import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/logic/game_engine.dart';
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
  late int targetPosition; 
  
  int movesLeft = 8;
  List<int> visitedSquares = [];
  bool isGameWon = false; 

  // Gidilebilecek karelerin listesi (Nokta koymak için)
  List<int> possibleMoves = [];

  @override
  void initState() {
    super.initState();
    
    // 1. Atı Başlangıç Noktasına Koy (Sağ Alt)
    knightPosition = (widget.gridSize * widget.gridSize) - 1;
    visitedSquares.add(knightPosition);

    // 2. Hedefi Belirle (Sol Üst - Index 0)
    targetPosition = 0; 
    
    // 3. İlk hamle olasılıklarını hesapla
    _calculateMoves(); 
  }

  // --- YARDIMCI: Gidilebilecek Yerleri Hesapla ---
  void _calculateMoves() {
    setState(() {
      possibleMoves = GameEngine.getPossibleMoves(
        knightPosition, 
        widget.gridSize, 
        visitedSquares
      );
    });
  }

  // --- TIKLAMA MANTIĞI ---
  void handleSquareClick(int targetIndex) {
    if (isGameWon) return;

    // A) STRATEJİK GERİ ÇEKİLME (Costly Undo - Ceza Puanlı)
    // Eğer kullanıcı geldiği kareye (bir önceki adıma) tıklıyorsa:
    if (visitedSquares.length > 1 && targetIndex == visitedSquares[visitedSquares.length - 2]) {
        setState(() {
          visitedSquares.removeLast(); // Listeden sil
          knightPosition = targetIndex; // Atı geri al
          movesLeft--; // Ceza: Hamle hakkı düşer!
        });
        
        // Geri çekildikten sonra yeni olasılıkları hesapla
        _calculateMoves(); 

        // Eğer geri dönerken puanı bittiyse oyun biter
        if (movesLeft <= 0 && !isGameWon) {
           _showGameOverDialog();
        }
        return;
    }
    
    // B) HAMLE HAKKI KONTROLÜ
    if (movesLeft <= 0) {
      _showGameOverDialog();
      return;
    }

    // C) ZATEN GİDİLDİ Mİ?
    if (GameEngine.isSquareVisited(visitedSquares, targetIndex)) return;

    // D) HAREKET GEÇERLİ Mİ? (L Çiziyor mu?)
    if (GameEngine.isValidMove(knightPosition, targetIndex, widget.gridSize)) {
      
      setState(() {
        knightPosition = targetIndex;
        visitedSquares.add(targetIndex);
        movesLeft--;
      });
      
      // Hamle sonrası yeni olasılıkları hesapla
      _calculateMoves();

      // --- KAZANMA ve KAYBETME KONTROLÜ ---
      if (GameEngine.isTargetReached(targetIndex, targetPosition)) {
        setState(() { isGameWon = true; });
        _showWinDialog(); 
      } else if (movesLeft <= 0) {
        _showGameOverDialog();
      }

    } else {
      print("Hatalı Hamle!");
    }
  }

  // --- POPUP: KAZANDIN ---
  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Tebrikler! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/hedef.png', height: 64),
            const SizedBox(height: 16),
            const Text("Hedefe ulaştın!", textAlign: TextAlign.center),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // Haritaya dön
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.plusGreen),
            child: const Text("Sonraki Level"),
          ),
        ],
      ),
    );
  }

  // --- POPUP: KAYBETTİN ---
  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Oyun Bitti 😔", textAlign: TextAlign.center),
        content: const Text("Hamle hakkın tükendi.", textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text("Tekrar Dene", style: TextStyle(color: AppColors.closeRed)),
          ),
        ],
      ),
    );
  }

  // --- SARI UNDO BUTONU (Cezasız Geri Alma) ---
  void undoMove() {
    if (isGameWon) return;

    if (visitedSquares.length > 1) {
      setState(() {
        visitedSquares.removeLast();
        knightPosition = visitedSquares.last;
        movesLeft++; // Hakkı geri iade et
      });
      _calculateMoves(); // Olasılıkları güncelle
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
              // 1. ÜST PANEL
              GameTopBar(
                level: widget.levelId,
                movesLeft: movesLeft,
                onClose: () => Navigator.pop(context),
              ),
              
              const Spacer(),
              
              // 2. OYUN TAHTASI
              Center(
                child: GameBoard(
                  gridSize: widget.gridSize,
                  knightPosition: knightPosition,
                  targetPosition: targetPosition, // Hedef
                  visitedSquares: visitedSquares, // Geçmiş
                  possibleMoves: possibleMoves,   // İpuçları (Noktalar)
                  onSquareTap: handleSquareClick, // Tıklama
                ),
              ),
              
              const Spacer(),
              
              // 3. ALT PANEL (UNDO)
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