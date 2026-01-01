import 'dart:ui';

import 'package:boo/core/local.dart';
import 'package:boo/core/style/color_pallete.dart';
import 'package:boo/core/style/style.dart';
import 'package:boo/domain/models/user.dart';
import 'package:boo/presentation/widgets/user/user_detail/user_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

part 'appbar.dart';
part 'user_match_action.dart';
part 'swipeable_user_card.dart';
part 'swipe_overlay_icons.dart';

enum SwipeDirection { left, right }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<int> _currentUserIndex = ValueNotifier(0);
  final users = sampleUsers();
  final GlobalKey<_SwipeableUserCardState> _swipeableCardKey = GlobalKey();
  final GlobalKey<SwipeOverlayIconsState> _swipeOverlayIconsKey = GlobalKey();

  static const double _bottomInset = 18;

  @override
  void initState() {
    super.initState();
  }

  void _onLike() async {
    await _swipeOverlayIconsKey.currentState?.showOverlay(SwipeDirection.right);
    await _swipeableCardKey.currentState?.animateSwipe(SwipeDirection.right);
    await _swipeOverlayIconsKey.currentState?.hideOverlay();
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
    );
  }

  void _onReject() async {
    await _swipeOverlayIconsKey.currentState?.showOverlay(SwipeDirection.left);
    await _swipeableCardKey.currentState?.animateSwipe(SwipeDirection.left);
    await _swipeOverlayIconsKey.currentState?.hideOverlay();
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final navigationBar = _NavigationBar(onLike: _onLike, onReject: _onReject);
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: context.color.background,
      appBar: _AppBar(),
      bottomNavigationBar: navigationBar,
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final height = constraints.maxHeight;
              return SingleChildScrollView(
                controller: _scrollController,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14,
                  ).copyWith(top: padding.top + _AppBar.appBarHeight + 16),
                  child: Column(
                    children: [
                      _SwipeableUserCard(
                        key: _swipeableCardKey,
                        users: users,
                        currentUserIndex: _currentUserIndex,
                        height: height,
                      ),
                      const SizedBox(height: _bottomInset),
                      Visibility(
                        visible: false,
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        child: navigationBar,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned.fill(child: SwipeOverlayIcons(key: _swipeOverlayIconsKey)),
        ],
      ),
    );
  }
}

class _NavigationBar extends StatelessWidget {
  final VoidCallback? onLike;
  final VoidCallback? onReject;
  const _NavigationBar({this.onLike, this.onReject});

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        viewPadding: MediaQuery.of(
          context,
        ).viewPadding.copyWith(bottom: _HomeScreenState._bottomInset),
      ),
      child: Column(
        spacing: 8,
        mainAxisAlignment: .end,
        children: [
          _UserMatchActions(onLike: onLike, onReject: onReject),
          ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: BottomNavigationBar(
                elevation: 0,
                backgroundColor: context.color.background.applyOpacity(.2),
                selectedItemColor: context.color.primary,
                unselectedItemColor: context.color.onBackground,
                type: BottomNavigationBarType.fixed,

                items: [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.favorite),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search_outlined),
                    label: 'Chat',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_outline),
                    label: 'Favorites',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    label: 'Profile',
                  ),
                  BottomNavigationBarItem(
                    icon: Badge.count(
                      count: 1,
                      child: Icon(Icons.message_outlined),
                    ),
                    label: 'Settings',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyClass extends StatelessWidget {}
