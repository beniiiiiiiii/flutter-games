import 'package:flutter/material.dart';
import 'screens/sudoku_screen.dart';
import 'screens/minesweeper_screen.dart';
import 'screens/flappy_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Hub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Game Hub")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _menuButton(
              context: context,
              label: "Sudoku",
              page: const SudokuScreen(),
            ),
            _menuButton(
              context: context,
              label: "Minesweeper",
              page: const MinesweeperScreen(),
            ),
            _menuButton(
              context: context,
              label: "Flappy Bird",
              page: const FlappyScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton({
    required BuildContext context,
    required String label,
    required Widget page,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50)),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Text(label, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
