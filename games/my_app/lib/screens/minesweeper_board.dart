import 'package:flutter/material.dart';
import 'minesweeper_logic.dart';

class MinesweeperBoard extends StatelessWidget {
  final MinesweeperLogic logic;
  final Function(int r, int c) onReveal;
  final Function(int r, int c) onFlag;

  const MinesweeperBoard({
    super.key,
    required this.logic,
    required this.onReveal,
    required this.onFlag,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: logic.cols / logic.rows,
      child: GridView.builder(
        itemCount: logic.rows * logic.cols,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: logic.cols,
        ),
        itemBuilder: (context, index) {
          int r = index ~/ logic.cols;
          int c = index % logic.cols;
          Cell cell = logic.grid[r][c];

          Color bg = Colors.grey.shade300;
          String text = "";

          if (cell.revealed) {
            if (cell.isMine) {
              bg = Colors.red.shade300;
              text = "💣";
            } else {
              bg = Colors.grey.shade200;
              text = cell.number == 0 ? "" : cell.number.toString();
            }
          } else {
            if (cell.flagged) {
              text = "🚩";
            }
          }

          return GestureDetector(
            onTap: () => onReveal(r, c),
            // Long press on mobile still toggles flag
            onLongPress: () => onFlag(r, c),
            // Right-click / secondary tap on desktop or web should also toggle flag
            onSecondaryTap: () => onFlag(r, c),
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: bg,
                border: Border.all(color: Colors.black54),
              ),
              child: Center(
                child: Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: cell.revealed && !cell.isMine
                        ? _numberColor(cell.number)
                        : Colors.black,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _numberColor(int n) {
    switch (n) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.red;
      case 4:
        return Colors.deepPurple;
      default:
        return Colors.black;
    }
  }
}
