import 'package:boo/core/style/style.dart';
import 'package:flutter/material.dart';

class ShadowContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? shadowColor;
  final double blurRadius;
  final double spreadRadius;
  final Offset shadowOffset;
  final bool clipChild;
  final ImageProvider? backgroundImage;

  const ShadowContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    this.borderRadius = 16,
    this.backgroundColor,
    this.shadowColor,
    this.blurRadius = 16,
    this.spreadRadius = 0,
    this.shadowOffset = const Offset(0, 8),
    this.clipChild = true,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    Widget content = Padding(padding: padding, child: child);

    if (clipChild) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: content,
      );
    }

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        image: backgroundImage != null
            ? DecorationImage(image: backgroundImage!, fit: BoxFit.cover)
            : null,
        color: backgroundColor ?? colors.background,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? colors.shadow,
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: shadowOffset,
          ),
        ],
      ),
      child: content,
    );
  }
}
