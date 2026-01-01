import 'package:boo/core/local.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/widgets/chip.dart';
import 'package:boo/core/widgets/container/card_container.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/personality/personality_view.dart';
import 'package:boo/presentation/widgets/user/user_card.dart';
import 'package:boo/presentation/widgets/user/user_photo_card.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class UserDetailView extends StatelessWidget {
  final User user;
  final EdgeInsets padding;
  final double height;
  const UserDetailView({
    super.key,
    required this.user,
    required this.height,
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
  });

  @override
  Widget build(BuildContext context) {
    final imageHeight = height * .6;
    final personalityHeight = height * .7;

    return Container(
      padding: padding,
      width: double.infinity,
      color: context.color.background,
      child: Column(
        spacing: 8,
        children: [
          UserCard(height: imageHeight, width: double.infinity, user: user),
          _LookingFor(user: user),
          _InterestSection(user: user),
          _UserImages(images: user.images, height: imageHeight, qna: user.qna),
          ScrollablePersonalityView(
            user: user,
            height: personalityHeight,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}

class _LookingFor extends StatelessWidget {
  final User user;
  const _LookingFor({required this.user});

  static const List<(IconData, String)> _advances = [
    (Icons.wine_bar, 'Socially'),
    (Icons.smoking_rooms, 'Socially'),
    (Icons.school, 'In grad school'),
    (Icons.child_care, 'Want Someday'),
    (Icons.work, 'WFH'),
  ];

  @override
  Widget build(BuildContext context) {
    final local = context.local;
    return CardContainer(
      width: double.infinity,
      child: Column(
        spacing: 8,
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 8,
            children: [
              Flexible(
                child: Text(
                  local.lookingFor.toUpperCase(),
                  style: context.textStyle.caption,
                ),
              ),
              ChipWidget.darkChip(context, label: user.lookingFor),
            ],
          ),
          Text(user.bio, style: context.textStyle.body),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _advances
                .map(
                  (advance) => ChipWidget.darkChip(
                    context,
                    label: advance.$2,
                    leading: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Icon(
                        advance.$1,
                        size: context.textStyle.caption.iconSize,
                        color: context.color.primary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _InterestSection extends StatelessWidget {
  final User user;
  const _InterestSection({required this.user});

  @override
  Widget build(BuildContext context) {
    final local = context.local;
    return CardContainer(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(local.interests, style: context.textStyle.body.bold),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: user.interests
                .map(
                  (interest) =>
                      ChipWidget.darkChip(context, label: "#$interest"),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Text(local.languages, style: context.textStyle.body.bold),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: user.languages
                .map(
                  (language) => Text(
                    language,
                    style: context.textStyle.caption.bold.withColor(
                      context.color.primary,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _UserImages extends StatelessWidget {
  final double height;
  final List<String> images;
  final List<UserQandA> qna;
  const _UserImages({
    required this.images,
    required this.height,
    required this.qna,
  });

  List<(String, UserQandA)> get qnaPairs {
    final length = math.min(images.length, qna.length);
    return List.generate(length, (index) => (images[index], qna[index]));
  }

  List<UserQandA> get remainingQna {
    print('2 qna: ${qna.length}');
    print('2 images: ${images.length}');
    if (qna.length <= images.length) return [];
    print('remainingQna: ${qna.sublist(images.length)}');
    return qna.sublist(images.length);
  }

  List<String> get remainingImages {
    if (images.length <= qna.length) return [];
    return images.sublist(qna.length);
  }

  Widget _buildQna(BuildContext context, UserQandA qna) {
    final textStyle = context.textStyle;
    return CardContainer(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: .start,
        spacing: 4,
        children: [
          Text(qna.question, style: textStyle.titleSmall.bold),
          Text(qna.answer, style: textStyle.body),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        ...remainingImages.map(
          (image) => UserPhotoCard(
            height: height,
            width: double.infinity,
            imageUrl: image,
          ),
        ),
        ...qnaPairs.map(
          (qna) => Column(
            spacing: 8,
            crossAxisAlignment: .start,
            children: [
              UserPhotoCard(
                height: height,
                width: double.infinity,
                imageUrl: qna.$1,
              ),
              _buildQna(context, qna.$2),
            ],
          ),
        ),
        ...remainingQna.map((qna) => _buildQna(context, qna)),
      ],
    );
  }
}
