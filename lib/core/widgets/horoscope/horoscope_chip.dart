import 'package:boo/core/constant/assets_contant.dart';
import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/widgets/chip.dart';
import 'package:flutter/material.dart';

class HoroscopeChip extends StatelessWidget {
  final String horoscope;
  final EdgeInsets padding;
  final TextStyle? labelStyle;

  const HoroscopeChip({
    super.key,
    required this.horoscope,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
    this.labelStyle = const TextStyle(fontWeight: FontWeight.bold),
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    final color = context.color;

    return ChipWidget(
      label: horoscope,
      backgroundImage: AssetImage(AssetsConstant.horoscopBackground),
      textColor: Colors.white,
      padding: EdgeInsets.zero,
      labelWidget: Container(
        margin: EdgeInsets.zero,
        padding: padding,
        decoration: BoxDecoration(
          color: color.background.applyOpacity(.6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          horoscope,
          style:
              labelStyle ??
              textStyle.caption.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
