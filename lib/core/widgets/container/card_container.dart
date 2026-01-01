import 'package:boo/core/style/style.dart';
import 'package:boo/core/widgets/container/shadow_container.dart';
import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  final Color? shadowColor;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final double? borderRadius;
  final double? width;
  final double? height;
  final double spreadRadius;
  final double blurRadius;
  final Offset shadowOffset;
  const CardContainer({
    super.key,
    required this.child,
    this.shadowColor,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.all(4),
    this.borderRadius = 16,
    this.width,
    this.height,
    this.spreadRadius = 2,
    this.blurRadius = 3,
    this.shadowOffset = const Offset(0, 1),
  });

  @override
  Widget build(BuildContext context) {
    final color = context.color;
    final shadowColor = this.shadowColor ?? color.shadow;
    return ShadowContainer(
      backgroundColor: color.background,
      shadowColor: shadowColor,
      margin: margin,
      borderRadius: borderRadius ?? 16,
      width: width,
      height: height,
      padding: padding,
      blurRadius: blurRadius,
      spreadRadius: spreadRadius,
      shadowOffset: shadowOffset,
      child: child,
    );
  }
}
