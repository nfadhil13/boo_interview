import 'package:flutter/material.dart';

extension BoxDecorationStyling on BoxDecoration {
  BoxDecoration blurShadow(BuildContext context) => copyWith(
    boxShadow: [
      BoxShadow(
        color: Colors.white.withAlpha(56),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(10, 10),
      ),
    ],
  );

  BoxDecoration roundedCorners(double radius) =>
      copyWith(borderRadius: BorderRadius.circular(radius));

  BoxDecoration networkImage(String imageUrl) => copyWith(
    image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
  );
}
