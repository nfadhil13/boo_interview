import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:flutter/material.dart';

class PersonalityViewAll extends StatelessWidget {
  const PersonalityViewAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        'View All',
        style: context.textStyle.body.bold.withColor(
          context.color.primary,
        ),
      ),
    );
  }
}

