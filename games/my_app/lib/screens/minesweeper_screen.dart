import 'package:flutter/material.dart';
import 'minesweeper_board.dart';
import 'minesweeper_logic.dart';

class MinesweeperScreen extends StatefulWidget {
  const MinesweeperScreen({super.key});

  @override
  State<MinesweeperScreen> createState() => _MinesweeperScreenState();
}

class _MinesweeperScreenState extends State<MinesweeperScreen> {
  late MinesweeperLogic logic;
  bool gameOver = false;
  bool win = false;

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    logic = MinesweeperLogic(rows: 9, cols: 9, mines: 10);
    gameOver = false;
    win = false;
    setState(() {});
  }

  void _reveal(int r, int c) {
    if (gameOver) return;

    bool steppedOnMine = logic.reveal(r, c);

    if (steppedOnMine) {
      gameOver = true;
    } else if (logic.checkWin()) {
      win = true;
      gameOver = true;
    }

    setState(() {});
  }

  void _flag(int r, int c) {
    if (gameOver) return;
    logic.toggleFlag(r, c);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Minesweeper"),
        actions: [
          IconButton(onPressed: _newGame, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Text(
            gameOver
                ? (win ? "🎉 You Win!" : "💥 Game Over!")
                : "Tap = Reveal, Long Press = Flag",
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Center(
              child: MinesweeperBoard(
                logic: logic,
                onReveal: _reveal,
                onFlag: _flag,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
