import 'dart:math';

class Cell {
  bool isMine;
  bool revealed;
  bool flagged;
  int number;

  Cell({
    this.isMine = false,
    this.revealed = false,
    this.flagged = false,
    this.number = 0,
  });
}

class MinesweeperLogic {
  final int rows;
  final int cols;
  final int mines;

  late List<List<Cell>> grid;

  MinesweeperLogic({this.rows = 9, this.cols = 9, this.mines = 10}) {
    _generateBoard();
  }

  void _generateBoard() {
    grid = List.generate(rows, (_) => List.generate(cols, (_) => Cell()));

    _placeMines();
    _calculateNumbers();
  }

  void _placeMines() {
    Random rnd = Random();
    int placed = 0;

    while (placed < mines) {
      int r = rnd.nextInt(rows);
      int c = rnd.nextInt(cols);

      if (!grid[r][c].isMine) {
        grid[r][c].isMine = true;
        placed++;
      }
    }
  }

  void _calculateNumbers() {
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c].isMine) continue;

        int count = 0;
        for (int rr = r - 1; rr <= r + 1; rr++) {
          for (int cc = c - 1; cc <= c + 1; cc++) {
            if (_inBounds(rr, cc) && grid[rr][cc].isMine) {
              count++;
            }
          }
        }
        grid[r][c].number = count;
      }
    }
  }

  bool _inBounds(int r, int c) => r >= 0 && c >= 0 && r < rows && c < cols;

  /// Reveal cell + flood fill
  bool reveal(int r, int c) {
    if (!_inBounds(r, c) || grid[r][c].flagged || grid[r][c].revealed) {
      return false;
    }

    grid[r][c].revealed = true;

    // Step on mine — return true meaning game over
    if (grid[r][c].isMine) return true;

    // If zero-number tile, flood-fill neighbors
    if (grid[r][c].number == 0) {
      for (int rr = r - 1; rr <= r + 1; rr++) {
        for (int cc = c - 1; cc <= c + 1; cc++) {
          if (_inBounds(rr, cc)) reveal(rr, cc);
        }
      }
    }

    return false;
  }

  void toggleFlag(int r, int c) {
    if (!grid[r][c].revealed) {
      grid[r][c].flagged = !grid[r][c].flagged;
    }
  }

  bool checkWin() {
    int revealedCount = 0;
    for (var row in grid) {
      for (var cell in row) {
        if (cell.revealed) revealedCount++;
      }
    }
    return revealedCount == rows * cols - mines;
  }
}
