import 'package:material_ui/material_ui.dart';

/// Clean geometric brand mark for Refundia (shield + return arrow).
class RefundiaLogo extends StatelessWidget {
  const RefundiaLogo({
    super.key,
    this.size = 40,
    this.showWordmark = false,
  });

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Widget mark = Semantics(
      label: 'Refundia logo',
      image: true,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: scheme.primary,
          borderRadius: BorderRadius.circular(size * 0.28),
        ),
        child: CustomPaint(
          painter: _RefundiaMarkPainter(
            foreground: scheme.onPrimary,
            accent: scheme.secondaryContainer,
          ),
        ),
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            'Refundia',
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _RefundiaMarkPainter extends CustomPainter {
  const _RefundiaMarkPainter({
    required this.foreground,
    required this.accent,
  });

  final Color foreground;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint strokePaint = Paint()
      ..color = foreground
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Circular return arc
    final Rect arcRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.52),
      width: w * 0.52,
      height: h * 0.52,
    );
    canvas.drawArc(arcRect, -2.5, 4.3, false, strokePaint);

    // Arrowhead pointing left-upwards
    final Path arrow = Path()
      ..moveTo(w * 0.27, h * 0.36)
      ..lineTo(w * 0.24, h * 0.22)
      ..lineTo(w * 0.38, h * 0.26);
    canvas.drawPath(arrow, strokePaint);

    // Small trust dot in the center
    final Paint dotPaint = Paint()..color = accent;
    canvas.drawCircle(Offset(w * 0.5, h * 0.52), w * 0.075, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _RefundiaMarkPainter oldDelegate) {
    return oldDelegate.foreground != foreground || oldDelegate.accent != accent;
  }
}
