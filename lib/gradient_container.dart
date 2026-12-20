import 'package:flutter/material.dart';
import 'package:roll_dice_app/styled_text.dart';

const StartAligment = Alignment.topLeft;
const EndAligment = Alignment.bottomRight;

// Alternativa 1
class GradientContainer extends StatelessWidget {
  GradientContainer(this.color1, this.color2, {super.key});

// Alternativa 3: nota = Mantemos a classe
  GradientContainer.green({super.key})
      : color1 = Colors.green,
        color2 = Colors.greenAccent;

  final Color color1;
  final Color color2;
  var activeDiceImage = 'assets/images/dice-1.png';

  void rolldice () {
    activeDiceImage = 'assets/images/dice-1.png';
    print('Mudando a imagem...');
  }



  @override
  Widget build (context) {
    return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color1, color2],
              begin: StartAligment,
              end: EndAligment,
            )
          ),
          child: Center(
            child:Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  activeDiceImage, 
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
                // StyledText('Hello, World!'),
              ],
            ),
          ),
          );
        }
      }

// Alternativa 2
// class GradientContainer extends StatelessWidget {
//   const GradientContainer({super.key,required this.colors});

//   final List<Color> colors;

//   @override
//   Widget build (context) {
//     return Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: colors,
//               begin: StartAligment,
//               end: EndAligment,
//             )
//           ),
//           child: const Center(
//             child: StyledText('Hello, World!'),
//           ),
//           );
//         }
//       }