import 'package:boo/core/local.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/core/style/text_style.dart';
import 'package:boo/core/widgets/container/card_container.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/personality/cognitive/cognitive_view.dart';
import 'package:boo/presentation/widgets/user/personality/mbti/mbti_view.dart';
import 'package:boo/presentation/widgets/user/personality/zodiac/zodiac_view.dart';
import 'package:flutter/material.dart';

class ScrollablePersonalityView extends StatefulWidget {
  final User user;
  final double height;
  final double width;
  const ScrollablePersonalityView({
    super.key,
    required this.user,
    required this.height,
    required this.width,
  });

  @override
  State<ScrollablePersonalityView> createState() =>
      _ScrollablePersonalityViewState();
}

class _ScrollablePersonalityViewState extends State<ScrollablePersonalityView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _tabs = const ['16 TYPE', 'COGNITIVE FUNCTIONS', 'ZODIAC'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: CardContainer(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            _PersonalityTabs(controller: _tabController, tabs: _tabs),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  MBTIView(
                    user: widget.user,
                    height: widget.height,
                    width: widget.width,
                  ),
                  CognitiveView(
                    user: widget.user,
                    height: widget.height,
                    width: widget.width,
                  ),
                  ZodiacView(
                    user: widget.user,
                    height: widget.height,
                    width: widget.width,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                context.local.swipeToLearnMore,
                style: context.textStyle.captionSmall.withColor(
                  context.color.gray,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonalityTabs extends StatelessWidget {
  final TabController controller;
  final List<String> tabs;
  const _PersonalityTabs({required this.controller, required this.tabs});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.textStyle;
    return TabBar(
      tabAlignment: TabAlignment.center,
      controller: controller,
      labelColor: context.color.primary,
      unselectedLabelColor: context.color.gray,
      indicatorColor: Colors.transparent,
      indicatorWeight: 1,
      isScrollable: true,
      labelStyle: textStyle.captionSmall.bold.withColor(context.color.primary),
      unselectedLabelStyle: textStyle.captionSmall.bold.withColor(
        context.color.gray,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
      indicatorPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      tabs: tabs.map((tab) => Tab(text: tab)).toList(),
    );
  }
}
