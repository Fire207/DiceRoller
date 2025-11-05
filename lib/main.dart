import 'package:flutter/material.dart';
import 'package:first_app/gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: GradientContainer(
          Color.fromARGB(255, 11, 182, 235),
          Color.fromARGB(255, 224, 96, 4),
        ),
      ),
    ),
  );
}
