part of 'home_screen.dart';

class _UserMatchActions extends StatelessWidget {
  final VoidCallback? onReject;
  final VoidCallback? onLike;

  const _UserMatchActions({this.onReject, this.onLike});

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;

          // Calculate button sizes with max constraints
          final maxMainButtonSize = 60.0; // Maximum size for main buttons
          final maxSmallButtonSize = 50.0; // Maximum size for small buttons

          // Use a smaller fraction of available width for buttons
          final buttonAreaWidth =
              availableWidth * 0.6; // Use 60% of width for buttons

          // Button size ratios: smaller buttons get 0.8, main buttons get 1.0
          final smallButtonRatio = 0.7;
          final mainButtonRatio = 1.0;
          final totalRatio =
              (smallButtonRatio * 3) +
              (mainButtonRatio * 2); // 3 small + 2 main

          final baseButtonSize = buttonAreaWidth / totalRatio;
          final calculatedSmallSize = baseButtonSize * smallButtonRatio;
          final calculatedMainSize = baseButtonSize * mainButtonRatio;

          // Apply max constraints to prevent buttons from getting too big
          final smallButtonSize = calculatedSmallSize > maxSmallButtonSize
              ? maxSmallButtonSize
              : calculatedSmallSize;
          final mainButtonSize = calculatedMainSize > maxMainButtonSize
              ? maxMainButtonSize
              : calculatedMainSize;

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ActionButton(
                icon: Icons.rocket_launch,
                color: colors.primary,
                size: smallButtonSize,
              ),
              _ActionButton(
                icon: Icons.close,
                color: Colors.red,
                size: mainButtonSize,
                onTap: onReject,
              ),
              _ActionButton(
                icon: Icons.favorite,
                color: Colors.pink.shade300,
                size: smallButtonSize,
              ),
              _ActionButton(
                icon: Icons.favorite,
                color: colors.primary,
                size: mainButtonSize,
                onTap: onLike,
              ),
              _ActionButton(
                icon: Icons.flash_on,
                color: colors.primary,
                size: smallButtonSize,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.size,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.background,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.applyOpacity(.1),
              blurRadius: 8,
              spreadRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: color, size: size * 0.5),
      ),
    );
  }
}
