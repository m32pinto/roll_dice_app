import 'package:flutter/material.dart';
import 'package:roll_dice_app/gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        // Alternativa 1
        // body: GradientContainer(Colors.green, Colors.greenAccent),
        // Alternativa 2
        // body: GradientContainer(colors: [Colors.green, Colors.greenAccent]),
        // Alternativa 3
        body: const GradientContainer.green(),
      ),
    ),
  );
}

