import 'package:flutter/material.dart';

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key});

  @override
  Widget build (context) {
    return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.deepPurple, 
                Colors.purple
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          ),
          child: Center(
            child: Text('Hello, World!', 
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              ),
            ),
          )
        );
      }
    }