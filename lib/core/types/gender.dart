import 'package:flutter/material.dart';

enum Gender {
  male(icon: Icons.male, backgroundColor: '0xFF42A5F5'), // Light Blue
  female(icon: Icons.female, backgroundColor: '0xFFF06292'), // Light Pink
  pereferNotToSay(
    icon: Icons.question_mark,
    backgroundColor: '0xFFEF5350',
  ); // Light Red

  final IconData icon;
  final String backgroundColor;
  const Gender({required this.icon, required this.backgroundColor});
}
