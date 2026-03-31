import 'package:flutter/material.dart';
import 'sudoku_board.dart';
import 'sudoku_logic.dart';

class SudokuScreen extends StatefulWidget {
  const SudokuScreen({super.key});

  @override
  State<SudokuScreen> createState() => _SudokuScreenState();
}

class _SudokuScreenState extends State<SudokuScreen> {
  final logic = SudokuLogic();

  late List<List<int>> solution;
  late List<List<int>> puzzle;
  late List<List<int>> userGrid;

  int selectedRow = -1;
  int selectedCol = -1;

  @override
  void initState() {
    super.initState();
    _generateGame();
  }

  void _generateGame() {
    solution = logic.generateSolvedBoard();
    puzzle = logic.generatePuzzle(solution, 50); // Medium difficulty
    userGrid = List.generate(9, (r) => List.generate(9, (c) => puzzle[r][c]));
    setState(() {});
  }

  void _selectCell(int row, int col) {
    if (puzzle[row][col] == 0) {
      setState(() {
        selectedRow = row;
        selectedCol = col;
      });
    }
  }

  void _enterNumber(int num) {
    if (selectedRow == -1) return;
    if (puzzle[selectedRow][selectedCol] != 0) return;

    setState(() {
      userGrid[selectedRow][selectedCol] = num;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sudoku"),
        actions: [
          IconButton(onPressed: _generateGame, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Reserve space for number pad + vertical gaps so the board can
          // scale to the remaining area and avoid overflow on small screens.
          const double verticalGap = 20.0;
          const double numberPadHeight = 60.0;

          final availableHeight =
              constraints.maxHeight - (verticalGap * 2) - numberPadHeight;

          return Column(
            children: [
              const SizedBox(height: verticalGap),
              // Board expands to availableSpace but won't overflow because
              // SudokuBoard measures its own size and clamps to its parent.
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        // Limit the board to the smaller of available height or width
                        maxHeight: availableHeight > 0
                            ? availableHeight
                            : constraints.maxHeight * 0.6,
                        maxWidth: constraints.maxWidth,
                      ),
                      child: SudokuBoard(
                        puzzle: puzzle,
                        userGrid: userGrid,
                        selectedRow: selectedRow,
                        selectedCol: selectedCol,
                        onCellTap: _selectCell,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: verticalGap),
              _numberPad(),
            ],
          );
        },
      ),
    );
  }

  Widget _numberPad() {
    return SizedBox(
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(9, (i) {
          int num = i + 1;
          return ElevatedButton(
            onPressed: () => _enterNumber(num),
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              minimumSize: const Size(45, 45),
            ),
            child: Text(num.toString()),
          );
        }),
      ),
    );
  }
}
