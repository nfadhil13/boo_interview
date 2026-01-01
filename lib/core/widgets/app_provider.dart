import 'package:boo/core/local.dart';
import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:flutter/material.dart';

class AppProvider extends StatelessWidget {
  final Widget child;
  const AppProvider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AppLocalizationProvider(
      dictionary: Dictionary.defaultInstance,
      child: AppStyleProvider(
        colorPallete: DarkColorPallete(),
        textStyles: TextStyleImpl(),
        child: child,
      ),
    );
  }
}
