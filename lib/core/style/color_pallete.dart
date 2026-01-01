import 'package:flutter/material.dart';

// Use class insted of constants to allow for more flexiblity
abstract class ColorPallete {
  static ColorPallete get instance => DarkColorPallete();

  Color get background;
  Color get onBackground;
  Color get primary;
  Color get onPrimary;
  Color get shadow;
  Color get gray;
}

class DarkColorPallete implements ColorPallete {
  @override
  Color get primary => const Color(0xFF4EDCD8);
  @override
  Color get onPrimary => Colors.white;
  @override
  Color get background => Colors.black;
  @override
  Color get onBackground => Color(0xFFF5F5F5);
  @override
  Color get shadow => Colors.white.withAlpha((0.3 * 256).floor());
  @override
  Color get gray => const Color(0xFF808080);
}

extension ColorPalleteExtension on Color {
  Color applyOpacity(double opacity) => withAlpha((opacity * 256).floor());
}
