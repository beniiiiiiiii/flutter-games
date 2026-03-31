import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'flappy_bird_widget.dart';

class FlappyGame extends StatefulWidget {
  const FlappyGame({super.key});

  @override
  State<FlappyGame> createState() => _FlappyGameState();
}

class _FlappyGameState extends State<FlappyGame>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;

  // Bird position and physics
  double birdY = 0; // -1 to 1
  double velocity = 0;
  double gravity = -4.5;
  double jumpForce = 1.7;

  // Pipes
  List<double> pipeX = [2, 3.5]; // Start offscreen
  List<double> pipeGapY = [0.4, -0.2]; // Center of gap vertically
  double pipeWidth = 0.2;
  double gapSize = 0.35;

  bool running = false;
  bool gameOver = false;
  int score = 0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_updateGame);
  }

  void _start() {
    setState(() {
      running = true;
      gameOver = false;
      birdY = 0;
      velocity = 0;
      score = 0;
      pipeX = [2, 3.5];
      pipeGapY = [0.3, -0.1];
    });
    _ticker.start();
  }

  void _jump() {
    if (!running) {
      _start();
      return;
    }
    velocity = jumpForce;
  }

  void _updateGame(Duration elapsed) {
    if (!running || gameOver) return;

    double dt = 1 / 60;

    // Bird physics
    velocity += gravity * dt;
    birdY -= velocity * dt;

    // Move pipes
    for (int i = 0; i < pipeX.length; i++) {
      pipeX[i] -= 1 * dt;

      // Recycle pipe when offscreen
      if (pipeX[i] < -1.5) {
        pipeX[i] = 2.2;
        pipeGapY[i] = Random().nextDouble() * 1.4 - 0.7;
        score++;
      }
    }

    // Collision
    if (_isColliding()) {
      _endGame();
    }

    setState(() {});
  }

  bool _isColliding() {
    // Out of bounds
    if (birdY > 1 || birdY < -1) return true;

    // Check pipe collision
    for (int i = 0; i < pipeX.length; i++) {
      double bx = pipeX[i];

      // Bird horizontally overlaps pipe
      if (bx < 0.2 && bx > -0.2) {
        double gapTop = pipeGapY[i] - gapSize;
        double gapBottom = pipeGapY[i] + gapSize;

        if (birdY < gapTop || birdY > gapBottom) {
          return true;
        }
      }
    }
    return false;
  }

  void _endGame() {
    gameOver = true;
    running = false;
    _ticker.stop();
    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  Widget _buildPipe(double x, double gapY) {
    return Stack(
      children: [
        // Top pipe
        Align(
          alignment: Alignment(x, gapY - gapSize - 1),
          child: Container(
            width: MediaQuery.of(context).size.width * pipeWidth,
            height: MediaQuery.of(context).size.height * 0.7,
            color: Colors.green,
          ),
        ),
        // Bottom pipe
        Align(
          alignment: Alignment(x, gapY + gapSize + 1),
          child: Container(
            width: MediaQuery.of(context).size.width * pipeWidth,
            height: MediaQuery.of(context).size.height * 0.7,
            color: Colors.green,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _jump,
      child: Stack(
        children: [
          // Background
          Container(color: Colors.lightBlue.shade200),

          // Bird
          FlappyBirdWidget(birdY: birdY),

          // Pipes
          for (int i = 0; i < pipeX.length; i++)
            _buildPipe(pipeX[i], pipeGapY[i]),

          // Score
          Align(
            alignment: const Alignment(0, -0.9),
            child: Text(
              score.toString(),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ),

          // Game Over text
          if (gameOver)
            const Center(
              child: Text(
                "GAME OVER",
                style: TextStyle(fontSize: 42, color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }
}
