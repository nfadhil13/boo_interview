import 'package:auto_size_text/auto_size_text.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/widgets/container/card_container.dart';
import 'package:boo/domain/models/personality_profile.dart';
import 'package:flutter/material.dart';

class PersonalityMetricBar extends StatelessWidget {
  final Color color;
  final PersonalityMetric metric;
  const PersonalityMetricBar({
    super.key,
    required this.metric,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return CardContainer(
      spreadRadius: 3,
      blurRadius: 5,
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            child: AutoSizeText(
              metric.label,
              style: textStyle.caption,
              maxLines: 1,
            ),
          ),
          Text(
            '${(metric.value * 100).round()}%',
            style: textStyle.caption.withColor(color).bold,
          ),
        ],
      ),
    );
  }
}
