part of 'home_screen.dart';

class SwipeOverlayIcons extends StatefulWidget {
  const SwipeOverlayIcons({super.key});

  @override
  State<SwipeOverlayIcons> createState() => SwipeOverlayIconsState();
}

class SwipeOverlayIconsState extends State<SwipeOverlayIcons>
    with TickerProviderStateMixin {
  // Overlay animation controller
  late AnimationController _overlayAnimationController;

  // Overlay icon animations
  late Animation<Offset> _rejectIconAnimation;
  late Animation<Offset> _likeIconAnimation;

  bool _isAnimating = false;
  SwipeDirection? _currentSwipeDirection;

  @override
  void initState() {
    super.initState();

    // Initialize overlay animation controller
    _overlayAnimationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );

    // Reject icon animation (slides in from left)
    _rejectIconAnimation =
        Tween<Offset>(
          begin: const Offset(-1.5, 0),
          end: const Offset(-0.3, 0),
        ).animate(
          CurvedAnimation(
            parent: _overlayAnimationController,
            curve: Curves.elasticOut,
          ),
        );

    // Like icon animation (slides in from right)
    _likeIconAnimation =
        Tween<Offset>(
          begin: const Offset(1.5, 0),
          end: const Offset(0.3, 0),
        ).animate(
          CurvedAnimation(
            parent: _overlayAnimationController,
            curve: Curves.elasticOut,
          ),
        );
  }

  @override
  void dispose() {
    _overlayAnimationController.dispose();
    super.dispose();
  }

  // Public method to show overlay icons
  Future<void> showOverlay(SwipeDirection direction) async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
      _currentSwipeDirection = direction;
    });

    // Start overlay animation
    await _overlayAnimationController.forward();

    await Future.delayed(const Duration(milliseconds: 100));
  }

  // Public method to hide overlay icons
  Future<void> hideOverlay() async {
    await _overlayAnimationController.reverse();

    setState(() {
      _isAnimating = false;
      _currentSwipeDirection = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Always return the widget structure, but make it invisible when not animating
    return AnimatedBuilder(
      animation: _overlayAnimationController,
      builder: (context, child) {
        // Show icons when animating, otherwise show nothing
        if (!_isAnimating || _currentSwipeDirection == null) {
          return const SizedBox.shrink();
        }

        return Stack(
          children: [
            // Reject icon (X) from left
            if (_currentSwipeDirection == SwipeDirection.left)
              Positioned(
                left: 50,
                top: MediaQuery.of(context).size.height * 0.2,
                child: Transform.translate(
                  offset: Offset(
                    _rejectIconAnimation.value.dx * 100, // Simplified animation
                    0,
                  ),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.red.applyOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.applyOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 25,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),

            // Like icon (✓) from right
            if (_currentSwipeDirection == SwipeDirection.right)
              Positioned(
                right: 50,
                top: MediaQuery.of(context).size.height * 0.2,
                child: Transform.translate(
                  offset: Offset(
                    _likeIconAnimation.value.dx * 100, // Simplified animation
                    0,
                  ),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.green.applyOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.applyOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 25,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
