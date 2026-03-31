import 'package:flutter/material.dart';
import 'flappy_game.dart';

class FlappyScreen extends StatelessWidget {
  const FlappyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: FlappyGame());
  }
}
