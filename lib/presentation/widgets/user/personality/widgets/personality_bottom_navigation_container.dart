import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:flutter/material.dart';

class PersonalityBottomNavigationContainer extends StatelessWidget {
  final Widget child;
  const PersonalityBottomNavigationContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colors.background.applyOpacity(.2),
            colors.background.applyOpacity(.55),
            colors.background,
          ],
          stops: const [0.001, 0.1, 0.2],
        ),
        boxShadow: [
          BoxShadow(
            color: colors.gray.applyOpacity(.1),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ).copyWith(bottom: 4),
      child: child,
    );
  }
}
