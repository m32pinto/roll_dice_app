import 'package:flutter/material.dart';
import 'package:roll_dice_app/portfolio_link.dart';
import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState () {
    return _DiceRollerState ();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;
  var activeDiceImage = 'assets/images/dice-1.png';

  void rolldice () {
    // Alternativa 1
    // var diceRoll = Random().nextInt(6) + 1;
    setState(() {
      // Alternativa 2
          currentDiceRoll = randomizer.nextInt(6) + 1;
          // Alternativa 1
          // activeDiceImage = 'assets/images/dice-$diceRoll.png';
    });
  }

  @override
  Widget build (context) {
    return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  // Alternativa 1
                  // activeDiceImage,
                  // Alternativa 2
                  'assets/images/dice-$currentDiceRoll.png',
                  width: 200
                ),
                // Alternativa 2 de espaçamento: SizedBox
                const SizedBox(height: 20),
                TextButton(
                  onPressed: rolldice,
                  style: TextButton.styleFrom(
                    // Alternativa 1 de espaçamento padding
                    // padding: const EdgeInsets.only(
                    //   top: 20
                    // ),
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(
                      fontSize: 28,
                    ),
                  ),
                  child: const Text('Roll Dice'),
                ),
                portfolioLink(),
                // StyledText('Hello, World!'),
              ], 
            );
          }
        }
