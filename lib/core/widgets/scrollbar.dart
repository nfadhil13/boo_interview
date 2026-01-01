import 'package:boo/core/style/style.dart';
import 'package:flutter/material.dart';

class BooScrollbar extends StatelessWidget {
  final ScrollController scrollController;
  final Widget child;
  const BooScrollbar({
    super.key,
    required this.scrollController,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      interactive: true,
      thumbVisibility: true,
      trackVisibility: true,
      thickness: 6,
      radius: const Radius.circular(2),
      thumbColor: context.color.gray,
      controller: scrollController,
      child: child,
    );
  }
}
