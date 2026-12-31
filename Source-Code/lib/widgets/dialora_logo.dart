import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Unique vector brand mark for Dialora: a warm terracotta rounded badge
/// featuring overlapping dialogue arcs styled like a "D", paired with a
/// saffron soundwave accent and peacock-teal pinpoint.
class DialoraLogo extends StatelessWidget {
  const DialoraLogo({
    super.key,
    this.size = 32,
    this.showWordmark = false,
  });

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final mark = Semantics(
      label: 'Dialora logo',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _DialoraLogoPainter(),
        ),
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(width: size * 0.28),
        Text(
          'Dialora',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

class _DialoraLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Warm terracotta rounded-square emblem
    final bgRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(w * 0.28),
    );
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          AppTheme.terracotta,
          Color(0xFF93371B),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRRect(bgRect, bgPaint);

    // Subtle inner saffron rim
    final rimPaint = Paint()
      ..color = AppTheme.saffron.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.04;
    canvas.drawRRect(bgRect.deflate(w * 0.05), rimPaint);

    // Stylized "D" formed as a dialogue bubble spine + rounded bowl
    final dPaint = Paint()
      ..color = const Color(0xFFFFFDF9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.11
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final dPath = Path()
      ..moveTo(w * 0.30, h * 0.27)
      ..lineTo(w * 0.30, h * 0.69)
      ..cubicTo(
        w * 0.68,
        h * 0.72,
        w * 0.74,
        h * 0.56,
        w * 0.74,
        h * 0.47,
      )
      ..cubicTo(
        w * 0.74,
        h * 0.35,
        w * 0.64,
        h * 0.25,
        w * 0.30,
        h * 0.27,
      );
    canvas.drawPath(dPath, dPaint);

    // Speech bubble tail accent pointing toward bottom-left
    final tailPaint = Paint()
      ..color = const Color(0xFFFFFDF9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.30, h * 0.69),
      Offset(w * 0.22, h * 0.78),
      tailPaint,
    );

    // Saffron voice-wave arc inside the "D"
    final wavePaint = Paint()
      ..color = AppTheme.saffron
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.46, h * 0.48),
        width: w * 0.24,
        height: h * 0.24,
      ),
      -0.8,
      1.6,
      false,
      wavePaint,
    );

    // Peacock-teal regional pinpoint dot
    final dotPaint = Paint()..color = const Color(0xFF4CC0C0);
    canvas.drawCircle(Offset(w * 0.46, h * 0.48), w * 0.055, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
