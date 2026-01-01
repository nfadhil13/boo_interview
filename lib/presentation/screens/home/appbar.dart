part of 'home_screen.dart';

class _AppBar extends StatefulWidget implements PreferredSizeWidget {
  const _AppBar();

  static const double appBarHeight = 56;

  @override
  State<_AppBar> createState() => _AppBarState();

  @override
  Size get preferredSize => Size.fromHeight(appBarHeight);
}

class _AppBarState extends State<_AppBar> {
  ScrollNotificationObserverState? _scrollNotificationObserver;
  bool _scrolledUnder = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scrollNotificationObserver?.removeListener(_handleScrollNotification);
    final ScaffoldState? scaffoldState = Scaffold.maybeOf(context);

    if (scaffoldState != null &&
        (scaffoldState.isDrawerOpen || scaffoldState.isEndDrawerOpen)) {
      return;
    }
    _scrollNotificationObserver = ScrollNotificationObserver.maybeOf(context);
    _scrollNotificationObserver?.addListener(_handleScrollNotification);
  }

  @override
  void dispose() {
    if (_scrollNotificationObserver != null) {
      _scrollNotificationObserver!.removeListener(_handleScrollNotification);
      _scrollNotificationObserver = null;
    }
    super.dispose();
  }

  void _handleScrollNotification(ScrollNotification notification) {
    // Filter out notifications from nested scrollables
    // Only process notifications from the main scroll view
    if (notification is! ScrollUpdateNotification) return;

    final ScrollMetrics metrics = notification.metrics;

    // Filter by depth - nested scrollables (like ListViews inside TabBarView)
    // typically have depth > 2. The main SingleChildScrollView has depth 0-1.
    // This prevents the appbar from reacting to nested scroll notifications
    // from personality_view.dart tabs (MBTI, Cognitive, Zodiac views)
    if (notification.depth > 1) return;

    final bool oldScrolledUnder = _scrolledUnder;
    switch (metrics.axisDirection) {
      case AxisDirection.up:
        // Scroll view is reversed
        _scrolledUnder = metrics.extentAfter > _AppBar.appBarHeight;
      case AxisDirection.down:
        _scrolledUnder = metrics.extentBefore > _AppBar.appBarHeight;
      case AxisDirection.right:
      case AxisDirection.left:
        // Scrolled under is only supported in the vertical axis, and should
        // not be altered based on horizontal notifications of the same
        // predicate since it could be a 2D scroller.
        break;
    }

    if (_scrolledUnder != oldScrolledUnder) {
      setState(() {
        // React to a change in WidgetState.scrolledUnder
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.local;
    final textStyle = context.textStyle;
    final color = context.color;
    final statusBarHeight = MediaQuery.paddingOf(context).top;

    final content = PreferredSize(
      preferredSize: Size.fromHeight(_AppBar.appBarHeight + statusBarHeight),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark,
        ),
        child: Container(
          height: _AppBar.appBarHeight + statusBarHeight,
          color: _scrolledUnder
              ? color.background.applyOpacity(.2)
              : color.background,
          child: Column(
            children: [
              SizedBox(height: statusBarHeight),
              SizedBox(
                height: _AppBar.appBarHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        child: Row(
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {},
                              icon: Icon(Icons.menu),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {},
                              icon: Icon(Icons.bolt, color: Colors.yellow),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(locale.appName, style: textStyle.title),
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.translate),
                              visualDensity: VisualDensity.compact,
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {},
                              icon: Icon(Icons.display_settings),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (_scrolledUnder) {
      return Container(
        color: Colors.transparent,
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: content,
          ),
        ),
      );
    }

    return content;
  }
}
