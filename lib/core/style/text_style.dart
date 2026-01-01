import 'package:flutter/material.dart';

// Use class insted of constants to allow for more flexiblity
abstract class TextStyles {
  TextStyle get title;
  TextStyle get subtitle;
  TextStyle get body;
  TextStyle get caption;
  TextStyle get titleMedium;
  TextStyle get titleSmall;
  TextStyle get captionSmall;
}

class TextStyleImpl implements TextStyles {
  TextStyleImpl();

  @override
  TextStyle get title => TextStyle(fontSize: 24, fontWeight: FontWeight.bold);

  @override
  TextStyle get subtitle =>
      TextStyle(fontSize: 16, fontWeight: FontWeight.normal);

  @override
  TextStyle get body => TextStyle(fontSize: 14, fontWeight: FontWeight.normal);

  @override
  TextStyle get caption =>
      TextStyle(fontSize: 12, fontWeight: FontWeight.normal);

  @override
  TextStyle get titleMedium =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.normal);

  @override
  TextStyle get titleSmall =>
      TextStyle(fontSize: 16, fontWeight: FontWeight.normal);

  @override
  TextStyle get captionSmall =>
      TextStyle(fontSize: 10, fontWeight: FontWeight.normal);
}

extension TextStyleExtension on TextStyle {
  TextStyle withWeight(FontWeight weight) => copyWith(fontWeight: weight);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
  TextStyle get w800 => copyWith(fontWeight: FontWeight.w800);
  TextStyle get w900 => copyWith(fontWeight: FontWeight.w900);
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get strikethrough =>
      copyWith(decoration: TextDecoration.lineThrough);
  TextStyle get uppercase => copyWith(letterSpacing: 2);
  TextStyle get lowercase => copyWith(letterSpacing: -2);
  TextStyle get capitalize => copyWith(letterSpacing: 1);
  TextStyle get small => copyWith(fontSize: 10);
  TextStyle withColor(Color color) => copyWith(color: color);

  double get iconSize => (fontSize ?? 0) * 1.2;
}
