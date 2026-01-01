import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/widgets/horoscope/horoscope_chip.dart';
import 'package:boo/domain/data/zodiac_profiles.dart';
import 'package:boo/domain/models/user.dart';
import 'package:flutter/material.dart';

class ZodiacView extends StatefulWidget {
  final User user;
  final double height;
  final double width;
  const ZodiacView({
    super.key,
    required this.user,
    required this.height,
    required this.width,
  });

  @override
  State<ZodiacView> createState() => _ZodiacViewState();
}

class _ZodiacViewState extends State<ZodiacView> {
  final scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final profile = getZodiacProfile(widget.user.horoscope);
    final textStyle = context.textStyle;
    final color = context.color;
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Scrollbar(
        child: SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Row(
                children: [
                  const Placeholder(fallbackHeight: 56, fallbackWidth: 56),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 6,
                      children: [
                        Text(
                          profile.dateRange,
                          style: textStyle.captionSmall.bold.withColor(
                            color.primary,
                          ),
                        ),
                        Text(profile.name, style: textStyle.titleMedium.w900),
                        HoroscopeChip(horoscope: profile.name),
                      ],
                    ),
                  ),
                ],
              ),
              Text(profile.paragraph, style: textStyle.body),
            ],
          ),
        ),
      ),
    );
  }
}
