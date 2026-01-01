import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/util/color_parser.dart';
import 'package:boo/core/widgets/chip.dart';
import 'package:boo/core/widgets/horoscope/horoscope_chip.dart';
import 'package:boo/core/widgets/mbti/mbti_chip.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/user_photo_card.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final double height;
  final double width;
  final User user;
  const UserCard({
    super.key,
    required this.height,
    required this.width,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.color;
    final textStyle = context.textStyle;
    return UserPhotoCard(
      height: height,
      width: width,
      imageUrl: user.picture,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: .end,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: .start,
                children: [
                  Row(
                    spacing: 0,
                    children: [
                      Flexible(
                        child: Text(
                          user.name,
                          style: textStyle.titleMedium.withWeight(
                            FontWeight.w900,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.check_circle,
                        color: color.primary,
                        size: textStyle.body.iconSize,
                      ),
                    ],
                  ),
                  Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: color.onBackground,
                        size: textStyle.body.iconSize,
                      ),
                      Flexible(
                        child: Text(
                          user.location,
                          style: textStyle.body.bold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      CountryFlag.fromCountryCode(
                        user.countryCode,
                        theme: EmojiTheme(size: textStyle.body.iconSize),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 4,
                    children: [
                      ChipWidget(
                        leading: Icon(
                          user.gender.icon,
                          size: textStyle.caption.iconSize,
                          color: color.onPrimary,
                        ),
                        label: user.age.toString(),
                        color: ColorParser.parse(user.gender.backgroundColor),
                        textColor: color.onPrimary,
                        fontSize: textStyle.caption.fontSize,
                      ),
                      MBTIChip(mbti: user.mbti),
                      HoroscopeChip(horoscope: user.horoscope),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
