import 'package:boo/core/widgets/container/shadow_container.dart';
import 'package:flutter/material.dart';

class UserPhotoCard extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final Widget? child;
  final double elevation;
  final Color shadowColor;
  static const double _borderRadius = 10;

  const UserPhotoCard({
    super.key,
    required this.height,
    required this.width,
    required this.imageUrl,
    this.child,
    this.elevation = 16,
    this.shadowColor = Colors.black26,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      width: width,
      height: height,
      backgroundImage: NetworkImage(imageUrl),
      borderRadius: _borderRadius,
      blurRadius: 3,
      spreadRadius: 3,
      shadowOffset: Offset(0, 1),
      clipChild: false,
      margin: const EdgeInsets.all(4),
      child: Padding(padding: EdgeInsets.zero, child: child),
    );
  }
}
