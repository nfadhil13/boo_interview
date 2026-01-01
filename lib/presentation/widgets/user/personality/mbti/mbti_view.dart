import 'package:anchor_scroll_controller/anchor_scroll_controller.dart';
import 'package:boo/core/ext/iterable_ext.dart';
import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/util/color_parser.dart';
import 'package:boo/core/widgets/chip.dart';
import 'package:boo/core/widgets/mbti/mbti_chip.dart';
import 'package:boo/domain/data/personality_profiles.dart';
import 'package:boo/domain/models/personality_profile.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/personality/widgets/personality_metric_bar.dart';
import 'package:boo/presentation/widgets/user/personality/widgets/personality_bottom_navigation_container.dart';
import 'package:boo/presentation/widgets/user/personality/widgets/personality_view_all.dart';
import 'package:flutter/material.dart';

class MBTIView extends StatelessWidget {
  final User user;
  final double height;
  final double width;
  const MBTIView({
    super.key,
    required this.user,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final profile = getProfileByMBTI(user.mbti);
    return SizedBox(
      height: height,
      width: width,
      child: _ScrollableMBTI(profile: profile),
    );
  }
}

class _ScrollableMBTI extends StatefulWidget {
  const _ScrollableMBTI({required this.profile});
  final PersonalityProfile profile;

  @override
  State<_ScrollableMBTI> createState() => _ScrollableMBTIState();
}

class _ScrollableMBTIState extends State<_ScrollableMBTI> {
  late final AnchorScrollController _scrollController;
  final ValueNotifier<int> _currentIndex = ValueNotifier(0);
  bool _isFromUserScroll = false;

  @override
  void initState() {
    super.initState();
    _scrollController = AnchorScrollController(
      onIndexChanged: (index, isFromUserScroll) {
        _isFromUserScroll = isFromUserScroll;
        if (!isFromUserScroll) return;
        _currentIndex.value = index;
      },
    );
    _currentIndex.addListener(() {
      if (_isFromUserScroll) return;
      _scrollController.scrollToIndex(index: _currentIndex.value);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final colors = context.color;
    final textStyle = context.textStyle;
    return Stack(
      children: [
        RawScrollbar(
          interactive: true,
          thumbVisibility: true,
          trackVisibility: true,
          thickness: 6,
          radius: const Radius.circular(2),
          thumbColor: context.color.gray,
          controller: _scrollController,
          child: ListView.separated(
            controller: _scrollController,
            padding: const EdgeInsets.all(16).copyWith(bottom: 64),
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemCount: profile.sections.length + 2,
            itemBuilder: (context, index) {
              late Widget child;
              if (index == 0) {
                child = _HeroSection(profile: profile);
              } else if (index == profile.sections.length + 1) {
                child = const PersonalityViewAll();
              } else {
                child = _PersonalitySectionView(
                  section: profile.sections[index - 1],
                );
              }
              return AnchorItemWrapper(
                index: index,
                controller: _scrollController,
                child: child,
              );
            },
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: PersonalityBottomNavigationContainer(
              child: Row(
                children: widget.profile.sections
                    .mapIndexed(
                      (index, section) => Expanded(
                        child: InkWell(
                          onTap: () {
                            _isFromUserScroll = false;
                            _currentIndex.value = index + 1;
                          },
                          child: Stack(
                            children: [
                              FittedBox(
                                alignment: Alignment.center,
                                child: Text(
                                  section.emoji,
                                  style: textStyle.body,
                                ),
                              ),
                              Positioned.fill(
                                child: ValueListenableBuilder<int>(
                                  valueListenable: _currentIndex,
                                  builder: (context, value, _) {
                                    if (value == index + 1) {
                                      return const SizedBox.shrink();
                                    }
                                    return Container(
                                      color: colors.background.applyOpacity(.6),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroSection extends StatelessWidget {
  final PersonalityProfile profile;
  const _HeroSection({required this.profile});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return Column(
      children: [
        Row(
          children: [
            Column(
              spacing: 12,
              children: [
                const Placeholder(fallbackHeight: 50, fallbackWidth: 60),
                MBTIChip(mbti: profile.type),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          profile.nickname,
                          style: textStyle.titleSmall.bold,
                        ),
                      ),
                      ChipWidget(
                        label: 'Compatible',
                        textColor: context.color.background,
                        color: context.color.primary,
                        fontSize: textStyle.caption.fontSize,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    spacing: 6,
                    children: profile.metrics
                        .map(
                          (metric) => Expanded(
                            child: LayoutBuilder(
                              builder: (context, constraints) => SizedBox(
                                height: constraints.maxWidth * 1.1,
                                child: PersonalityMetricBar(
                                  metric: metric,
                                  color: ColorParser.parse(
                                    profile.type.colorCode,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(profile.headline, style: context.textStyle.body),
      ],
    );
  }
}

class _PersonalitySectionView extends StatelessWidget {
  final PersonalitySection section;
  const _PersonalitySectionView({required this.section});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    final hasChips = section.highlightPoints?.isNotEmpty ?? false;
    final hasParagraphs = section.paragraphs?.isNotEmpty ?? false;
    final hasTips =
        (section.doItems?.isNotEmpty ?? false) ||
        (section.dontItems?.isNotEmpty ?? false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(section.emoji, style: textStyle.title),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                section.title,
                style: textStyle.titleMedium.withWeight(FontWeight.w900),
              ),
            ),
          ],
        ),
        if (section.subtitle != null)
          Text(section.subtitle!, style: textStyle.titleSmall),
        if (hasChips)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: section.highlightPoints!
                .map((item) => ChipWidget.darkChip(context, label: item))
                .toList(),
          ),
        if (hasParagraphs)
          _ParagraphGroup(
            paragraphs: section.paragraphs!,
            asBullets: section.paragraphsAsBullets,
          ),
        if (hasTips)
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              if (section.doItems?.isNotEmpty ?? false)
                _TipsColumn(
                  title: 'DO',
                  color: context.color.primary,
                  tips: section.doItems!,
                ),
              if (section.dontItems?.isNotEmpty ?? false)
                _TipsColumn(
                  title: "DON'T",
                  color: Colors.redAccent,
                  tips: section.dontItems!,
                ),
            ],
          ),
      ],
    );
  }
}

class _ParagraphGroup extends StatelessWidget {
  final List<String> paragraphs;
  final bool asBullets;
  const _ParagraphGroup({required this.paragraphs, required this.asBullets});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    if (!asBullets) {
      return Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: paragraphs
            .map((paragraph) => Text(paragraph, style: textStyle.body))
            .toList(),
      );
    }

    return Column(
      spacing: 8,
      children: paragraphs
          .map(
            (paragraph) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(top: 6, right: 8),
                  decoration: BoxDecoration(
                    color: context.color.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(child: Text(paragraph, style: textStyle.body)),
              ],
            ),
          )
          .toList(),
    );
  }
}

class _TipsColumn extends StatelessWidget {
  final String title;
  final Color color;
  final List<String> tips;
  const _TipsColumn({
    required this.title,
    required this.color,
    required this.tips,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(.15),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Text(title, style: textStyle.caption.bold.withColor(color)),
          ),
          ...tips.map(
            (tip) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(top: 6, right: 8),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(child: Text(tip, style: textStyle.body)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
