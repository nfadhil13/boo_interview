part of 'home_screen.dart';

class _SwipeableUserCard extends StatefulWidget {
  final List<User> users;
  final ValueNotifier<int> currentUserIndex;
  final double height;

  const _SwipeableUserCard({
    super.key,
    required this.users,
    required this.currentUserIndex,
    required this.height,
  });

  @override
  State<_SwipeableUserCard> createState() => _SwipeableUserCardState();
}

class _SwipeableUserCardState extends State<_SwipeableUserCard>
    with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _swipeAnimationController;
  late Animation<Offset> _swipeAnimation;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _swipeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Swipe animation (slide left/right)
    _swipeAnimation =
        Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(1.5, 0), // Will be updated based on direction
        ).animate(
          CurvedAnimation(
            parent: _swipeAnimationController,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _swipeAnimationController.dispose();
    super.dispose();
  }

  Future<void> animateSwipe(SwipeDirection direction) async {
    if (_isAnimating) return;

    _isAnimating = true;

    // Update animation end value based on direction
    _swipeAnimation =
        Tween<Offset>(
          begin: Offset.zero,
          end: direction == SwipeDirection.right
              ? const Offset(1.5, 0) // Swipe right for like
              : const Offset(-1.5, 0), // Swipe left for reject
        ).animate(
          CurvedAnimation(
            parent: _swipeAnimationController,
            curve: Curves.easeInOut,
          ),
        );

    // Start animation
    await _swipeAnimationController.forward();

    // Reset animation and change user
    _swipeAnimationController.reset();
    _increaseIndexOrReset();

    _isAnimating = false;
  }

  void _increaseIndexOrReset() {
    final currentIndex = widget.currentUserIndex.value;
    if (currentIndex < widget.users.length - 1) {
      widget.currentUserIndex.value = currentIndex + 1;
    } else {
      widget.currentUserIndex.value = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.currentUserIndex,
      builder: (context, value, child) {
        return AnimatedBuilder(
          animation: _swipeAnimationController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                _swipeAnimation.value.dx * MediaQuery.of(context).size.width,
                _swipeAnimation.value.dy * MediaQuery.of(context).size.height,
              ),
              child: UserDetailView(
                user: widget.users[value],
                height: widget.height,
              ),
            );
          },
        );
      },
    );
  }
}
