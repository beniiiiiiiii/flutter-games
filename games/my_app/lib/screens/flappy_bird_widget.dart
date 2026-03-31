import 'package:flutter/material.dart';

class FlappyBirdWidget extends StatelessWidget {
  final double birdY; // -1 to 1 vertical position
  final double birdWidth;
  final double birdHeight;

  const FlappyBirdWidget({
    super.key,
    required this.birdY,
    this.birdWidth = 0.1,
    this.birdHeight = 0.075,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment(0, birdY),
      child: Container(
        width: MediaQuery.of(context).size.width * birdWidth,
        height: MediaQuery.of(context).size.height * birdHeight,
        decoration: BoxDecoration(
          color: Colors.yellow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 3),
        ),
      ),
    );
  }
}
