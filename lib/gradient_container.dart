import 'package:flutter/material.dart';
import 'package:roll_dice_app/styled_text.dart';

const StartAligment = Alignment.topLeft;
const EndAligment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key});

  @override
  Widget build (context) {
    return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.deepPurple, 
                Colors.purple
              ],
              begin: StartAligment,
              end: EndAligment,
            )
          ),
          child: const Center(
            child: StyledText('Hello, World!'),
          ),
          );
        }
      }