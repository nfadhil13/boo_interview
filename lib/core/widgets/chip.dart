import 'package:boo/core/style/style.dart';
import 'package:boo/core/widgets/container/shadow_container.dart';
import 'package:flutter/material.dart';

class ChipWidget extends StatelessWidget {
  final String? label;
  final Color color;
  final Color textColor;
  final Widget? leading;
  final Widget? trailing;
  final ImageProvider? backgroundImage;
  final double borderRadius;
  final EdgeInsets padding;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double blurRadius;
  final double spreadRadius;
  final Offset shadowOffset;
  final Widget? labelWidget;
  const ChipWidget({
    super.key,
    required this.label,
    this.color = Colors.transparent,
    required this.textColor,
    this.leading,
    this.trailing,
    this.backgroundImage,
    this.borderRadius = _borderRadius,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    this.fontSize,
    this.fontWeight,
    this.blurRadius = 2,
    this.spreadRadius = -2,
    this.shadowOffset = const Offset(0, 0.5),
    this.labelWidget,
  });

  static const double _borderRadius = 12;

  factory ChipWidget.darkChip(
    BuildContext context, {
    required String label,
    Widget? leading,
  }) {
    final color = context.color;
    return ChipWidget(
      label: label,
      color: color.background,
      textColor: color.onBackground,
      fontSize: context.textStyle.caption.fontSize,
      fontWeight: FontWeight.bold,
      leading: leading,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      backgroundImage: backgroundImage,
      padding: padding,
      borderRadius: borderRadius,
      backgroundColor: color,
      shadowColor: Colors.white.withAlpha((0.8 * 256).floor()),
      blurRadius: 3,
      spreadRadius: -1,
      shadowOffset: Offset(0, 1),
      clipChild: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) leading!,
          if (labelWidget != null) labelWidget!,
          if (label != null && labelWidget == null)
            Text(
              label!,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize,
                fontWeight: fontWeight,
              ),
            ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
//     return Card(
//       color: color,
//       margin: EdgeInsets.zero,
//       elevation: 1,

//       shadowColor: Colors.white.withAlpha((0.8 * 256).floor()),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(borderRadius),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(borderRadius),
//           image: backgroundImage != null
//               ? DecorationImage(image: backgroundImage!, fit: BoxFit.cover)
//               : null,
//         ),
//         padding: padding,
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (leading != null) leading!,
//             Text(
//               label,
//               style: TextStyle(
//                 color: textColor,
//                 fontSize: fontSize,
//                 fontWeight: fontWeight,
//               ),
//             ),
//             if (trailing != null) trailing!,
//           ],
//         ),
//       ),
//     );
//   }
// }
