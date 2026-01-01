import 'package:flutter/material.dart';

class ColorParser {
  static Color parse(String colorCode) {
    return Color(int.parse(colorCode.replaceAll('0x', '0xFF')));
  }
}
