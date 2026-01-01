import 'package:anchor_scroll_controller/anchor_scroll_controller.dart';
import 'package:boo/core/ext/iterable_ext.dart';
import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/util/color_parser.dart';
import 'package:boo/domain/data/cognitive_profiles.dart';
import 'package:boo/domain/models/cognitive_profile.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/personality/widgets/personality_bottom_navigation_container.dart';
import 'package:boo/presentation/widgets/user/personality/widgets/personality_view_all.dart';
import 'package:flutter/material.dart';

class CognitiveView extends StatefulWidget {
  final User user;
  final double height;
  final double width;
  const CognitiveView({
    super.key,
    required this.user,
    required this.height,
    required this.width,
  });

  @override
  State<CognitiveView> createState() => _CognitiveViewState();
}

class _CognitiveViewState extends State<CognitiveView> {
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
    final profile = getCognitiveProfile(widget.user.mbti);
    final colors = context.color;
    final textStyle = context.textStyle;
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Stack(
        children: [
          RawScrollbar(
            interactive: true,
            thumbVisibility: true,
            trackVisibility: true,
            thickness: 6,
            radius: const Radius.circular(2),
            thumbColor: colors.gray,
            controller: _scrollController,
            child: ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.all(16).copyWith(bottom: 64),
              separatorBuilder: (_, _) => const SizedBox(height: 24),
              itemCount: profile.functions.length + 2,
              itemBuilder: (context, index) {
                late Widget child;
                if (index == 0) {
                  child = Align(
                    alignment: Alignment.center,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.primary.applyOpacity(.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      child: Text(
                        'CONSCIOUSNESS',
                        style: textStyle.caption.bold.withColor(colors.primary),
                      ),
                    ),
                  );
                } else if (index == profile.functions.length + 1) {
                  child = const PersonalityViewAll();
                } else {
                  child = _FunctionCard(section: profile.functions[index - 1]);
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
                  children: profile.functions
                      .mapIndexed(
                        (index, function) => Expanded(
                          child: InkWell(
                            onTap: () {
                              _isFromUserScroll = false;
                              _currentIndex.value = index + 1;
                            },
                            child: Stack(
                              children: [
                                FittedBox(
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.star,
                                    size: 24,
                                    color: ColorParser.parse(
                                      function.iconColor,
                                    ),
                                  ),
                                ),
                                Positioned.fill(
                                  child: ValueListenableBuilder<int>(
                                    valueListenable: _currentIndex,
                                    builder: (context, value, _) {
                                      if (value == index) {
                                        return const SizedBox.shrink();
                                      }
                                      return Container(
                                        color: colors.background.applyOpacity(
                                          .6,
                                        ),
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
      ),
    );
  }
}

class _FunctionCard extends StatelessWidget {
  final CognitiveFunctionSection section;
  const _FunctionCard({required this.section});

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyle = context.textStyle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.star,
              size: 48,
              color: ColorParser.parse(section.iconColor),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(
                    section.badge,
                    style: textStyle.caption.bold.withColor(colors.primary),
                  ),
                  Text(section.title, style: textStyle.titleSmall.w900),
                  Text(section.subtitle, style: textStyle.body.w600),
                ],
              ),
            ),
          ],
        ),
        Text(section.paragraph, style: textStyle.body),
      ],
    );
  }
}
