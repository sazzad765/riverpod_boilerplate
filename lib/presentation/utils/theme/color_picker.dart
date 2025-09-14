import 'package:flutter/material.dart';

class ColorPicker {
  final List<Color> colorList = [
    Colors.blue,
    Colors.red,
    Colors.grey,
    Colors.orange,
    Colors.green,
    Colors.brown,
    Colors.indigo,
    Colors.teal,
    Colors.purple,
    Colors.cyan,
    Colors.amber,
  ];

  // Method to get the next color in sequence (cycling infinitely)
  Color getNextColor(int index) {
    return colorList[index % colorList.length];
  }
}
