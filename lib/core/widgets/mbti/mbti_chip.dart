import 'package:boo/core/style/style.dart';
import 'package:boo/core/types/mbit.dart';
import 'package:boo/core/widgets/chip.dart';
import 'package:flutter/material.dart';

class MBTIChip extends StatelessWidget {
  final MBTI mbti;
  const MBTIChip({super.key, required this.mbti});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return ChipWidget(
      label: mbti.label,
      color: Color(int.parse(mbti.colorCode.replaceAll('0x', '0xFF'))),
      textColor: context.color.background,
      fontSize: textStyle.caption.fontSize,
    );
  }
}
