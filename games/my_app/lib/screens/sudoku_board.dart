import 'package:flutter/material.dart';

class SudokuBoard extends StatelessWidget {
  final List<List<int>> puzzle;
  final List<List<int>> userGrid;
  final int selectedRow;
  final int selectedCol;
  final Function(int row, int col) onCellTap;

  const SudokuBoard({
    super.key,
    required this.puzzle,
    required this.userGrid,
    required this.selectedRow,
    required this.selectedCol,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine the board size as the smaller of the available width/height
        final boardSize =
            constraints.hasBoundedWidth && constraints.hasBoundedHeight
            ? (constraints.maxWidth < constraints.maxHeight
                  ? constraints.maxWidth
                  : constraints.maxHeight)
            : constraints.maxWidth;

        // Cell size is boardSize / 9 but clamp to reasonable bounds
        final rawCell = boardSize / 9.0;
        final cellSize = rawCell.clamp(20.0, 48.0);

        return SizedBox(
          width: cellSize * 9,
          height: cellSize * 9,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 81,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 9,
              childAspectRatio: 1.0,
            ),
            itemBuilder: (context, index) {
              int row = index ~/ 9;
              int col = index % 9;

              bool isOriginal = puzzle[row][col] != 0;
              bool isSelected = selectedRow == row && selectedCol == col;

              int number = isOriginal ? puzzle[row][col] : userGrid[row][col];

              return GestureDetector(
                onTap: () => onCellTap(row, col),
                child: Container(
                  width: cellSize,
                  height: cellSize,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: ((row % 3 == 2) && (col % 3 == 2))
                          ? Colors.black
                          : Colors.grey.shade400,
                    ),
                    color: isSelected ? Colors.blue.shade100 : Colors.white,
                  ),
                  child: Center(
                    child: Text(
                      number == 0 ? "" : number.toString(),
                      style: TextStyle(
                        fontSize: (cellSize * 0.5).clamp(12.0, 22.0),
                        fontWeight: isOriginal
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isOriginal ? Colors.black : Colors.blue,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
