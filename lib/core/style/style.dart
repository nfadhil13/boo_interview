import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:flutter/material.dart';

class AppStyleProvider extends InheritedWidget {
  final ColorPallete colorPallete;
  final TextStyles textStyles;

  const AppStyleProvider({
    super.key,
    required this.colorPallete,
    required this.textStyles,
    required super.child,
  });

  static AppStyleProvider of(BuildContext context) {
    final AppStyleProvider? result = context
        .dependOnInheritedWidgetOfExactType<AppStyleProvider>();
    assert(result != null, 'No AppStyle found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(AppStyleProvider oldWidget) {
    return colorPallete != oldWidget.colorPallete ||
        textStyles != oldWidget.textStyles;
  }
}

extension BuildContextStyleExtension on BuildContext {
  ColorPallete get color => AppStyleProvider.of(this).colorPallete;
  TextStyles get textStyle => AppStyleProvider.of(this).textStyles;
}
