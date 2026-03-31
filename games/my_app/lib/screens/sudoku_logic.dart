import 'dart:math';

class SudokuLogic {
  /// Generates a completed board using backtracking
  List<List<int>> generateSolvedBoard() {
    List<List<int>> board = List.generate(9, (_) => List.generate(9, (_) => 0));
    _fillBoard(board);
    return board;
  }

  bool _fillBoard(List<List<int>> board) {
    for (int row = 0; row < 9; row++) {
      for (int col = 0; col < 9; col++) {
        if (board[row][col] == 0) {
          List<int> numbers = List.generate(9, (i) => i + 1)..shuffle();
          for (int num in numbers) {
            if (isValid(board, row, col, num)) {
              board[row][col] = num;
              if (_fillBoard(board)) return true;
              board[row][col] = 0;
            }
          }
          return false;
        }
      }
    }
    return true;
  }

  /// Removes numbers to create a playable puzzle
  List<List<int>> generatePuzzle(List<List<int>> solved, int holes) {
    List<List<int>> puzzle = List.generate(
      9,
      (r) => List.generate(9, (c) => solved[r][c]),
    );

    Random rnd = Random();

    int count = holes;
    while (count > 0) {
      int r = rnd.nextInt(9);
      int c = rnd.nextInt(9);
      if (puzzle[r][c] != 0) {
        puzzle[r][c] = 0;
        count--;
      }
    }
    return puzzle;
  }

  /// Check if num can be placed in cell
  bool isValid(List<List<int>> board, int row, int col, int num) {
    for (int i = 0; i < 9; i++) {
      if (board[row][i] == num) return false;
      if (board[i][col] == num) return false;
    }

    int sr = row - row % 3;
    int sc = col - col % 3;

    for (int r = 0; r < 3; r++) {
      for (int c = 0; c < 3; c++) {
        if (board[sr + r][sc + c] == num) return false;
      }
    }

    return true;
  }
}
