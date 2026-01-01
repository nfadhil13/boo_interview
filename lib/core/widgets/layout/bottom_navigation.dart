import 'package:boo/core/style/style.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class BooBottomNav extends StatelessWidget {
  final int currentIndex;
  final List<BottomNavigationItem> items;
  const BooBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: items
          .mapIndexed(
            (index, item) => Expanded(
              child: _BottomNavigationItem(
                icon: item.icon,
                label: item.label,
                isActive: currentIndex == index,
              ),
            ),
          )
          .toList(),
    );
  }
}

class BottomNavigationItem {
  final IconData icon;
  final String label;
  const BottomNavigationItem({required this.icon, required this.label});
}

class _BottomNavigationItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  const _BottomNavigationItem({
    required this.icon,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return Column(
      spacing: 4,
      children: [
        Icon(icon),
        FittedBox(child: Text(label)),
      ],
    );
  }
}
