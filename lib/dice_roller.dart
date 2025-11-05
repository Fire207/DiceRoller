import 'dart:math'; // Math package, which makes the randomizer possible in Dart
import 'package:flutter/material.dart'; // General Dart UI-package
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart'; // Liquid-Glass package for Flutter

final randomizer = Random(); // The randomizer logic

// This is a public class for the DiceRoller compinent
class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

// This is a private class, which is responsible for generating the random numbers for the dices
class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll =
      2; // The number 2 is always the standard number, when the app starts

  // Function for rolling the dice
  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  // Button-widget, which uses the randomizer to generate a random number for the dice
  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
        const SizedBox(height: 20),

        // Button for "Roll Dice" with Liquid Glass Effect
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            blur: 16,
            thickness: 24,
            glassColor: Color(0x33FFFFFF),
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 24),
            child: TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(
                splashFactory: NoSplash.splashFactory,
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 28),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                backgroundColor: Colors.transparent,
              ),
              child: const Text('Roll Dice'),
            ),
          ),
        ),
      ],
    );
  }
}
